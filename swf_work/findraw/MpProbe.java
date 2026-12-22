// MpProbe.java — for v11.swf:
//  1) locate the per-frame player-only block in ObjH Run():
//     getlex con; pushbyte 0; ifnge +21; [getlocal0; getlex ix; initproperty gox;] <any 2>;
//     getlocal0; getlex bt_region; initproperty gor
//     -> abs offset of the gox-write triple (to be swapped with mp = mMp)
//  2) harvest multiname encodings: findproperty mp; getlex mMp; initproperty mp
//  3) locate StoryObjReborn: getlocal0; getlex storyO; getproperty mp; initproperty mMp2
//     -> abs offset + encodings (to be swapped with pushshort 99999; nop; nop)
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class MpProbe {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        List<long[]> hits = new ArrayList<>();
        for (int b = 0; b < abc.bodies.size(); b++) {
            MethodBody mb = abc.bodies.get(b);
            byte[] code = (byte[]) getField(mb, "codeBytes");
            if (code == null) continue;
            List<?> instrs = getInstrList(getField(mb, "code"));
            if (instrs == null) continue;
            for (int i = 0; i + 11 < instrs.size(); i++) {
                if (isLocal(instrs.get(i + 3)) && isLocal(instrs.get(i + 6)) && isLocal(instrs.get(i + 9))
                    && opIs(abc, instrs.get(i), "getlex", "con")
                    && opIs(abc, instrs.get(i + 1), "pushbyte", null)
                    && opIs(abc, instrs.get(i + 2), "ifnge", null)
                    && opIs(abc, instrs.get(i + 4), "getlex", "ix")
                    && opIs(abc, instrs.get(i + 5), "initproperty", "gox")
                    && opIs(abc, instrs.get(i + 10), "getlex", "bt_region")
                    && opIs(abc, instrs.get(i + 11), "initproperty", "gor")) {
                    hits.add(new long[]{b, i});
                    System.out.println("HIT body=" + b + " instr=" + i + " codeLen=" + code.length);
                }
            }
        }
        if (hits.size() != 1) {
            System.out.println("hits != 1: " + hits.size());
            // diagnostic: in body with codeLen 27689 (Run), find getlex con; pushbyte; ifnge and dump next 12 defs
            for (int b2 = 0; b2 < abc.bodies.size(); b2++) {
                MethodBody mb2 = abc.bodies.get(b2);
                byte[] code2 = (byte[]) getField(mb2, "codeBytes");
                if (code2 == null || code2.length != 27689) continue;
                List<?> instrs2 = getInstrList(getField(mb2, "code"));
                if (instrs2 == null) continue;
                for (int i2 = 0; i2 + 12 < instrs2.size(); i2++) {
                    try {
                        Object o0 = instrs2.get(i2), o1 = instrs2.get(i2 + 1), o2 = instrs2.get(i2 + 2);
                        if (o0 == null || o1 == null || o2 == null) continue;
                        if (defName(o0).contains("getlex") && "con".equals(mnName(abc, o0))
                            && defName(o1).contains("pushbyte")
                            && defName(o2).contains("ifnge")) {
                            System.out.println("cand body=" + b2 + " instr=" + i2 + " addr=" + addrOf(o0));
                            for (int k = 0; k <= 12; k++) {
                                Object ok = instrs2.get(i2 + k);
                                if (ok == null) { System.out.println("  +" + k + " NULL"); continue; }
                                String mn = null;
                                try { mn = mnName(abc, ok); } catch (Exception e) { mn = "<err>"; }
                                System.out.println("  +" + k + " " + defName(ok) + " mn=" + mn);
                            }
                        }
                    } catch (Exception e) { System.out.println("  cand scan err at " + i2 + ": " + e); }
                }
            }
            return;
        }

        int b = (int) hits.get(0)[0];
        int i = (int) hits.get(0)[1];
        MethodBody mb = abc.bodies.get(b);
        byte[] code = (byte[]) getField(mb, "codeBytes");
        List<?> instrs = getInstrList(getField(mb, "code"));
        String hay = iso(file);
        int codeStart = hay.indexOf(iso(code));
        System.out.println("codeStart=" + codeStart + " fullUnique=" + (hay.indexOf(iso(code), codeStart + 1) < 0));
        int[] opnge = (int[]) getField(instrs.get(i + 2), "operands");
        System.out.println("ifnge operand=" + (opnge != null && opnge.length > 0 ? opnge[0] : -1) + " (expect 21)");

        long addrGox = addrOf(instrs.get(i + 3));
        int absGox = codeStart + (int) addrGox;
        System.out.println("ABS offset of gox-write triple (7 bytes): " + absGox);
        StringBuilder sb = new StringBuilder();
        for (int k = absGox - 5; k < absGox + 26; k++) { if (k == absGox) sb.append("["); sb.append(String.format("%02X ", file[k] & 0xFF)); if (k == absGox + 6) sb.append("]"); }
        System.out.println("context: " + sb);

        // harvest mp = mMp encodings (findproperty mp; getlex mMp; initproperty mp)
        int found = 0;
        for (int j = 0; j + 2 < instrs.size(); j++) {
            if (opIs(abc, instrs.get(j), "findproperty", "mp") && opIs(abc, instrs.get(j + 1), "getlex", "mMp") && opIs(abc, instrs.get(j + 2), "initproperty", "mp")) {
                long a0 = addrOf(instrs.get(j));
                System.out.println("MP=mMp site: addr=" + a0
                    + "  findproperty mp: " + hexAt(file, codeStart + (int) a0, 3)
                    + "  getlex mMp: " + hexAt(file, codeStart + (int) a0 + 3, 3)
                    + "  initproperty mp: " + hexAt(file, codeStart + (int) a0 + 6, 3));
                if (++found > 2) break;
            }
        }

        // locate mMp2 assignment (getlocal0; getlex storyO; getproperty mp; setproperty mMp2)
        int found2 = 0;
        for (int j = 0; j + 3 < instrs.size(); j++) {
            if (isLocal(instrs.get(j)) && opIs(abc, instrs.get(j + 1), "getlex", "storyO") && opIs(abc, instrs.get(j + 2), "getproperty", "mp") && opIs(abc, instrs.get(j + 3), "setproperty", "mMp2")) {
                long a0 = addrOf(instrs.get(j));
                int abs2 = codeStart + (int) a0;
                System.out.println("MPM2 assign: body=" + b + " instr=" + j + " ABS=" + abs2 + " raw: " + hexAt(file, abs2, 13));
                if (++found2 > 2) break;
            }
        }
        System.out.println("mMp2 assign sites found: " + found2);
        // diagnostic: dump ALL instructions whose multiname is mMp2, with neighbors
        for (int b2 = 0; b2 < abc.bodies.size(); b2++) {
            MethodBody mb2 = abc.bodies.get(b2);
            byte[] code2 = (byte[]) getField(mb2, "codeBytes");
            if (code2 == null) continue;
            List<?> instrs2 = getInstrList(getField(mb2, "code"));
            if (instrs2 == null) continue;
            for (int j2 = 0; j2 < instrs2.size(); j2++) {
                Object oj = instrs2.get(j2);
                if (oj == null) continue;
                String mn = null;
                try { mn = mnName(abc, oj); } catch (Exception e) { continue; }
                if (!"mMp2".equals(mn)) continue;
                System.out.println("mMp2 ref: body=" + b2 + " instr=" + j2 + " def=" + defName(oj) + " addr=" + addrOf(oj));
                if (defName(oj).contains("setproperty")) {
                    byte[] cb2 = (byte[]) getField(mb2, "codeBytes");
                    String hay2 = iso(file);
                    int cs2 = hay2.indexOf(iso(cb2));
                    int abs2 = cs2 + (int) addrOf(oj);
                    System.out.println("   MP-MP2 SITE: codeStart=" + cs2 + " unique=" + (hay2.indexOf(iso(cb2), cs2 + 1) < 0)
                        + " ABS(setproperty)=" + abs2 + " raw[-7..+2]: " + hexAt(file, abs2 - 7, 10));
                }
                for (int k = Math.max(0, j2 - 3); k <= Math.min(instrs2.size() - 1, j2 + 1); k++) {
                    Object ok = instrs2.get(k);
                    if (ok == null) { System.out.println("   " + (k - j2) + " NULL"); continue; }
                    String mnk = null;
                    try { mnk = mnName(abc, ok); } catch (Exception e) { }
                    System.out.println("   " + (k - j2) + " " + defName(ok) + " mn=" + mnk);
                }
            }
        }
    }

    static boolean isLocal(Object in) throws Exception {
        String d = defName(in);
        return d != null && d.contains("getlocal0");
    }

    static boolean opIs(ABC abc, Object in, String defContains, String mnWanted) throws Exception {
        if (!defName(in).contains(defContains)) return false;
        if (mnWanted == null) return true;
        return mnWanted.equals(mnName(abc, in));
    }

    static String hexAt(byte[] f, int off, int len) {
        StringBuilder sb = new StringBuilder();
        for (int k = 0; k < len; k++) sb.append(String.format("%02X ", f[off + k] & 0xFF));
        return sb.toString().trim();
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
        if (cpool instanceof List && ops[0] >= 0 && ops[0] < ((List<?>) cpool).size()) {
            Object mn = ((List<?>) cpool).get(ops[0]);
            if (mn == null) return null;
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
