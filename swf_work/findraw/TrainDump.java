// TrainDump.java — find the largest method body (Data.Global cinit), dump instructions with
// resolved operand values and RAW FILE BYTES around the training entries.
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class TrainDump {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        // 1) find largest body
        int big = -1; int bigLen = -1;
        for (int b = 0; b < abc.bodies.size(); b++) {
            MethodBody mb = abc.bodies.get(b);
            byte[] code = (byte[]) getField(mb, "codeBytes");
            if (code != null && code.length > bigLen) { bigLen = code.length; big = b; }
        }
        System.out.println("largest body = " + big + " codeLen=" + bigLen);
        MethodBody mb = abc.bodies.get(big);
        byte[] code = (byte[]) getField(mb, "codeBytes");

        // 2) locate code region in file
        byte[] probe = new byte[Math.min(48, code.length)];
        System.arraycopy(code, 0, probe, 0, probe.length);
        String hay = iso(file);
        int codeStart = hay.indexOf(iso(probe));
        // verify full
        byte[] region = new byte[code.length];
        System.arraycopy(file, codeStart, region, 0, code.length);
        System.out.println("codeStart=" + codeStart + " fullMatch=" + Arrays.equals(region, code));

        // 3) instructions
        Object ac = getField(mb, "code");
        List<?> instrs = null;
        for (Field fl : ac.getClass().getDeclaredFields()) {
            fl.setAccessible(true);
            Object v = fl.get(ac);
            if (v instanceof List && ((List<?>) v).size() > 1000) { instrs = (List<?>) v; break; }
        }
        if (instrs == null) { System.out.println("NO INSTRS"); return; }
        System.out.println("instrs=" + instrs.size());

        // 4) find indices of pushstring z_woman01 (resolve via constants)
        Object consts = abc.constants;
        Object cs = getField(consts, "constant_string");
        List<?> strList = (List<?>) cs;
        Map<String, List<Integer>> want = new HashMap<>();
        for (String s : new String[]{"z_woman01", "village2"}) {
            List<Integer> idx = new ArrayList<>();
            for (int i = 0; i < strList.size(); i++) if (s.equals(strList.get(i))) idx.add(i);
            want.put(s, idx);
        }
        System.out.println("z_woman01 string idx: " + want.get("z_woman01") + "  village2: " + want.get("village2"));

        List<long[]> marks = new ArrayList<>(); // {instrIndex, addr}
        for (int i = 0; i < instrs.size(); i++) {
            Object in = instrs.get(i);
            Object def = getField(in, "definition");
            String name = def == null ? "?" : def.toString();
            int[] ops = (int[]) getField(in, "operands");
            if (name.contains("pushstring") && ops != null && ops.length == 1) {
                if (want.get("z_woman01").contains(ops[0])) marks.add(new long[]{i, addrOf(in)});
            }
        }
        System.out.println("pushstring z_woman01 found at instr count: " + marks.size());

        // 5) for each, dump prev 6 instrs + next 12 instrs with raw bytes
        for (long[] m : marks) {
            int i = (int) m[0];
            System.out.println("=== z_woman01 at instr " + i + " addr " + m[1] + " abs " + (codeStart + m[1]) + " ===");
            for (int k = Math.max(0, i - 6); k <= Math.min(instrs.size() - 1, i + 12); k++) {
                Object in = instrs.get(k);
                Object def = getField(in, "definition");
                String name = def == null ? "?" : def.toString();
                int[] ops = (int[]) getField(in, "operands");
                long a = addrOf(in);
                long a2 = (k + 1 < instrs.size()) ? addrOf(instrs.get(k + 1)) : code.length;
                int len = (int) (a2 - a);
                StringBuilder hex = new StringBuilder();
                for (int q = 0; q < len && a + q < code.length; q++) hex.append(String.format("%02X ", code[(int) (a + q)] & 0xFF));
                String res = "";
                if (ops != null && ops.length == 1 && name.contains("pushstring") && ops[0] < strList.size()) res = " \"" + strList.get(ops[0]) + "\"";
                System.out.println(String.format("  i=%d addr=%d len=%d %s %s%s | %s", k, a, len, name, ops == null ? "" : Arrays.toString(ops), res, hex.toString().trim()));
            }
        }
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
