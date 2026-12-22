// StProbe.java — locate the per-frame player-only block in Data/Game ObjH Run():
//   getlex con; pushbyte 0; ifnge <over-block>;          // if(con >= 0)
//   getlocal0; getlex ix;      initproperty gox;          // this.gox = ix
//   getlocal0; getlex iz;      initproperty goz;          // this.goz = iz   <-- to be swapped
//   getlocal0; getlex bt_region; initproperty gor;         // this.gor = bt_region
// Plan: swap the 7-byte [D0 60 mn_iz 68 mn_goz] with [D0 60 mn_mSt 68 mn_st] (same length)
// => every frame, for the human player only, this.st = this.mSt (stamina refilled).
// Also harvest u30 multiname encodings for st/mSt from the regen cap site (st = mSt).
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class StProbe {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        // find the 12-instruction sequence
        List<long[]> hits = new ArrayList<>();   // {bodyIdx, instrIdx}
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
                    && opIs(abc, instrs.get(i + 7), "getlex", "iz")
                    && opIs(abc, instrs.get(i + 8), "initproperty", "goz")
                    && opIs(abc, instrs.get(i + 10), "getlex", "bt_region")
                    && opIs(abc, instrs.get(i + 11), "initproperty", "gor")) {
                    hits.add(new long[]{b, i});
                    System.out.println("HIT body=" + b + " instr=" + i + " codeLen=" + code.length);
                }
            }
        }
        if (hits.size() != 1) { System.out.println("hits != 1: " + hits.size()); return; }

        int b = (int) hits.get(0)[0];
        int i = (int) hits.get(0)[1];
        MethodBody mb = abc.bodies.get(b);
        byte[] code = (byte[]) getField(mb, "codeBytes");
        List<?> instrs = getInstrList(getField(mb, "code"));
        String hay = iso(file);
        int codeStart = hay.indexOf(iso(code));
        System.out.println("codeStart=" + codeStart + " fullUnique=" + (hay.indexOf(iso(code), codeStart + 1) < 0));

        // ifnge operand should equal 21 (skips the 21-byte block)
        int[] opnge = (int[]) getField(instrs.get(i + 2), "operands");
        System.out.println("ifnge operand=" + (opnge != null && opnge.length > 0 ? opnge[0] : -1) + " (expect 21)");

        long addrSwap = addrOf(instrs.get(i + 6));   // getlocal0 before getlex iz
        int abs = codeStart + (int) addrSwap;
        System.out.println("ABS offset of goz-write triple (7 bytes): " + abs);
        StringBuilder sb = new StringBuilder();
        for (int k = abs - 12; k < abs + 24; k++) { if (k == abs) sb.append("["); sb.append(String.format("%02X ", file[k] & 0xFF)); if (k == abs + 6) sb.append("]"); }
        System.out.println("context: " + sb);

        // harvest multiname u30 encodings from the regen cap site in the SAME body:
        //   findproperty st; getlex mSt; initproperty st   (st = mSt)
        for (int j = 0; j + 2 < instrs.size(); j++) {
            String d0 = defName(instrs.get(j)), d1 = defName(instrs.get(j + 1)), d2 = defName(instrs.get(j + 2));
            if (d0.contains("findproperty") && d1.contains("getlex") && d2.contains("initproperty")
                && "st".equals(mnName(abc, instrs.get(j))) && "mSt".equals(mnName(abc, instrs.get(j + 1))) && "st".equals(mnName(abc, instrs.get(j + 2)))) {
                long a0 = addrOf(instrs.get(j)), a1 = addrOf(instrs.get(j + 1)), a2 = addrOf(instrs.get(j + 2));
                System.out.println("REGEN st=mSt site: addr=" + a0);
                System.out.println("  findproperty st raw: " + hexAt(file, codeStart + (int) a0, 3));
                System.out.println("  getlex mSt raw:      " + hexAt(file, codeStart + (int) a1, 3));
                System.out.println("  initproperty st raw: " + hexAt(file, codeStart + (int) a2, 3));
            }
        }
        // also harvest iz/goz raw bytes as they appear in the target block itself
        System.out.println("  getlex iz raw:      " + hexAt(file, codeStart + (int) addrOf(instrs.get(i + 7)), 3));
        System.out.println("  initproperty goz raw: " + hexAt(file, codeStart + (int) addrOf(instrs.get(i + 8)), 3));
        int[] opiz = (int[]) getField(instrs.get(i + 7), "operands");
        int[] opgoz = (int[]) getField(instrs.get(i + 8), "operands");
        System.out.println("  iz multiname index=" + (opiz != null && opiz.length > 0 ? opiz[0] : -1)
            + "  goz multiname index=" + (opgoz != null && opgoz.length > 0 ? opgoz[0] : -1));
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
