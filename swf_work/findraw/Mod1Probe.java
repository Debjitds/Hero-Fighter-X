// Mod1Probe.java — locate the else-branch `not_allow_choose_enemy = true` (findproperty na, pushtrue,
// setproperty na) inside Data.Global SetRuleParameters, and map it to a raw FILE offset in the SWF.
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class Mod1Probe {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        String target = "not_allow_choose_enemy";
        List<long[]> hits = new ArrayList<>();   // {bodyIdx, instrIdx, addr, bodyCodeLen}
        int triples = 0; int bodies = 0; int failedLists = 0; int nameFails = 0;
        for (int b = 0; b < abc.bodies.size(); b++) {
            MethodBody mb = abc.bodies.get(b);
            byte[] code = (byte[]) getField(mb, "codeBytes");
            if (code == null) continue;
            Object ac = getField(mb, "code");
            List<?> instrs = getInstrList(ac);
            if (instrs == null) { failedLists++; continue; }
            bodies++;
            for (int i = 0; i + 2 < instrs.size(); i++) {
                Object i0 = instrs.get(i), i1 = instrs.get(i + 1), i2 = instrs.get(i + 2);
                String n0 = defName(i0), n1 = defName(i1), n2 = defName(i2);
                if (n0.contains("findproperty") && n1.contains("pushtrue") && n2.contains("setproperty")) {
                    triples++;
                    String mn0 = mnName(abc, i0), mn2 = mnName(abc, i2);
                    if (mn0 == null || mn2 == null) { nameFails++; System.out.println("nameFAIL body=" + b + " mn0=" + mn0 + " mn2=" + mn2); }
                    if (target.equals(mn0) && target.equals(mn2)) {
                        long addr = addrOf(i1);
                        hits.add(new long[]{b, i, addr, code.length});
                        System.out.println("HIT body=" + b + " instr=" + i + " addr=" + addr + " codeLen=" + code.length);
                    }
                }
            }
        }
        if (hits.size() != 1) {
            System.out.println("hits != 1: " + hits.size() + " triples=" + triples + " bodies=" + bodies + " failedLists=" + failedLists + " nameFails=" + nameFails);
            if (triples > 0 && triples <= 30) {
                System.out.println("(all triples with names below)");
                // re-run listing for visibility
                for (int b = 0; b < abc.bodies.size(); b++) {
                    MethodBody mb2 = abc.bodies.get(b);
                    byte[] code2 = (byte[]) getField(mb2, "codeBytes");
                    if (code2 == null) continue;
                    List<?> instrs2 = getInstrList(getField(mb2, "code"));
                    if (instrs2 == null) continue;
                    for (int i = 0; i + 2 < instrs2.size(); i++) {
                        String n0 = defName(instrs2.get(i)), n1 = defName(instrs2.get(i + 1)), n2 = defName(instrs2.get(i + 2));
                        if (n0.contains("findproperty") && n1.contains("pushtrue") && n2.contains("setproperty")) {
                            System.out.println("  body=" + b + " instr=" + i + " mn=" + mnName(abc, instrs2.get(i)) + " / " + mnName(abc, instrs2.get(i + 2)));
                        }
                    }
                }
            }
            return;
        }

        // map to file offset via codeBytes full-match
        MethodBody mb = abc.bodies.get((int) hits.get(0)[0]);
        byte[] code = (byte[]) getField(mb, "codeBytes");
        String hay = iso(file);
        int codeStart = hay.indexOf(iso(code));
        System.out.println("codeStart=" + codeStart + " fullUnique=" + (hay.indexOf(iso(code), codeStart + 1) < 0));
        long addr = hits.get(0)[2];
        int abs = codeStart + (int) addr;
        System.out.println("ABS offset of pushtrue: " + abs);
        StringBuilder sb = new StringBuilder();
        for (int i = Math.max(0, abs - 16); i < Math.min(file.length, abs + 16); i++) {
            if (i == abs) sb.append("[");
            sb.append(String.format("%02X ", file[i] & 0xFF));
            if (i == abs) sb.append("]");
        }
        System.out.println("context: " + sb);
        System.out.println("byte at abs: " + String.format("%02X", file[abs] & 0xFF));
    }

    static List<?> getInstrList(Object code) throws Exception {
        if (code == null) return null;
        Field f = null;
        try { f = code.getClass().getDeclaredField("instrs"); f.setAccessible(true); return (List<?>) f.get(code); } catch (NoSuchFieldException e) { }
        for (Field fl : code.getClass().getDeclaredFields()) {
            fl.setAccessible(true);
            if (List.class.isAssignableFrom(fl.getType())) return (List<?>) fl.get(code);
        }
        return null;
    }

    static String defName(Object in) throws Exception {
        Object def = getField(in, "definition");
        return def == null ? "?" : def.toString();
    }

    static String mnName(ABC abc, Object in) throws Exception {
        int[] ops = (int[]) getField(in, "operands");
        if (ops == null || ops.length == 0) return null;
        Object consts = abc.constants;
        Object cpool = getField(consts, "constant_multiname");
        if (cpool instanceof List) {
            Object mn = ((List<?>) cpool).get(ops[0]);
            Object ni = getField(mn, "name_index");
            if (ni instanceof Integer) {
                Object cs = getField(consts, "constant_string");
                if (cs instanceof List && (Integer) ni > 0 && (Integer) ni < ((List<?>) cs).size()) {
                    Object s = ((List<?>) cs).get((Integer) ni);
                    return s instanceof String ? (String) s : null;
                }
            }
        }
        return null;
    }

    static long addrOf(Object in) throws Exception {
        Object v = getField(in, "address");
        return v instanceof Number ? ((Number) v).longValue() : -1;
    }

    static Object getField(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try { Field f = c.getDeclaredField(name); f.setAccessible(true); return f.get(o); } catch (NoSuchFieldException e) { }
            c = c.getSuperclass();
        }
        return null;
    }

    static String iso(byte[] b) { return new String(b, java.nio.charset.Charset.forName("ISO-8859-1")); }

    static byte[] readAll(InputStream in) throws IOException {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] b = new byte[1 << 20]; int n;
        while ((n = in.read(b)) > 0) bos.write(b, 0, n);
        in.close();
        return bos.toByteArray();
    }
}
