// CardProbe.java — dump instructions of a MethodBody, verify codeBytes matches raw file,
// and print absolute file offsets for target instructions.
// args: <swf> <bodyIndex>
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class CardProbe {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        int bodyIdx = Integer.parseInt(args[1]);
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }
        MethodBody mb = abc.bodies.get(bodyIdx);
        System.out.println("body " + bodyIdx + " method_info=" + mb.method_info);
        byte[] code = (byte[]) getField(mb, "codeBytes");

        // locate code region in file: search first 48 bytes of codeBytes
        int codeStart = -1;
        byte[] probe = new byte[Math.min(48, code.length)];
        System.arraycopy(code, 0, probe, 0, probe.length);
        String hay = iso(file);
        String nee = iso(probe);
        int from = 0;
        List<Integer> hits = new ArrayList<>();
        while (true) {
            int i = hay.indexOf(nee, from);
            if (i < 0) break;
            hits.add(i); from = i + 1;
            if (hits.size() >= 10) break;
        }
        System.out.println("codeBytes-prefix hits in file: " + hits);
        // verify full match for each hit
        for (int h : hits) {
            if (h + code.length > file.length) continue;
            byte[] region = new byte[code.length];
            System.arraycopy(file, h, region, 0, code.length);
            if (Arrays.equals(region, code)) { codeStart = h; System.out.println("FULL MATCH codeStart=" + h); break; }
        }
        if (codeStart < 0) { System.out.println("NO FULL MATCH — cannot map addresses"); return; }

        // show body header bytes just before codeStart (varint lengths): walk back to find maxstack etc.
        StringBuilder hexp = new StringBuilder("header bytes before code: ");
        for (int i = codeStart - 12; i < codeStart; i++) hexp.append(String.format("%02X ", file[i] & 0xFF));
        System.out.println(hexp);
        System.out.println("code length = " + code.length);

        Object ac = getField(mb, "code");
        List<?> instrs = null;
        for (Field f : ac.getClass().getDeclaredFields()) {
            f.setAccessible(true);
            Object v = f.get(ac);
            if (v instanceof List && ((List<?>) v).size() > 5) { instrs = (List<?>) v; break; }
        }
        if (instrs == null) { System.out.println("NO INSTR LIST"); return; }
        System.out.println("instrs = " + instrs.size());
        PrintStream ps = new PrintStream(new FileOutputStream(args[0] + ".body" + bodyIdx + ".instrs.txt"), true, "UTF-8");
        for (int i = 0; i < instrs.size(); i++) {
            Object in = instrs.get(i);
            Object def = getField(in, "definition");
            String name = def == null ? "?" : def.toString();
            int[] ops = (int[]) getField(in, "operands");
            Object addr = getField(in, "address");
            ps.println(i + "\t" + addr + "\t" + name + "\t" + (ops == null ? "" : Arrays.toString(ops)));
        }
        ps.close();
        System.out.println("dumped to " + args[0] + ".body" + bodyIdx + ".instrs.txt");

        // highlight: pushfalse/pushtrue/pushbyte-0 instructions with context
        for (int i = 0; i < instrs.size(); i++) {
            Object in = instrs.get(i);
            Object def = getField(in, "definition");
            String name = def == null ? "?" : def.toString();
            int[] ops = (int[]) getField(in, "operands");
            boolean pf = name.contains("pushfalse") || name.contains("PushFalse");
            boolean pt = name.contains("pushtrue") || name.contains("PushTrue");
            boolean p0 = (name.toLowerCase().contains("pushbyte") || name.toLowerCase().contains("pushshort") || name.toLowerCase().contains("pushint"))
                    && ops != null && ops.length == 1 && ops[0] == 0;
            if (pf || pt || p0) {
                String prev = i > 0 ? instrToString(instrs.get(i - 1)) : "-";
                String next = i + 1 < instrs.size() ? instrToString(instrs.get(i + 1)) : "-";
                long addr = addrOf(in);
                System.out.println((pf ? "PUSHFALSE" : pt ? "PUSHTRUE" : "PUSH0")
                        + " i=" + i + " addr=" + addr + " abs=" + (codeStart + addr)
                        + " [" + name + " " + (ops == null ? "" : Arrays.toString(ops)) + "]"
                        + " prev=" + prev + " next=" + next);
            }
        }
    }

    static String instrToString(Object in) throws Exception {
        Object def = getField(in, "definition");
        int[] ops = (int[]) getField(in, "operands");
        return (def == null ? "?" : def.toString()) + (ops == null ? "" : Arrays.toString(ops));
    }

    static long addrOf(Object in) throws Exception {
        Object v = getField(in, "address");
        if (v instanceof Number) return ((Number) v).longValue();
        return -1;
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
