// Locate.java — ask ffdec's model: instruction list of body 280 with displacements/opcodes/operands,
// and whether codeBytes equals the raw file bytes at the body's code area.
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class Locate {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }
        MethodBody mb = abc.bodies.get(280);
        byte[] code = (byte[]) getField(mb, "codeBytes");

        // 1) find raw header 98 02 08 0B 03 04 F7 19 (method280,max8,local11,init3,max4,size3223)
        byte[] hdr = new byte[]{(byte)0x98, 0x02, 0x08, 0x0B, 0x03, 0x04, (byte)0xF7, 0x19};
        int hp = -1;
        String hay = iso(file);
        for (int allow = 0; allow < 2 && hp < 0; allow++) {
            byte[] h2 = allow == 0 ? hdr : withFlag(hdr);
            String s = iso(h2);
            int idx = hay.indexOf(s);
            if (idx >= 0) { hp = idx; System.out.println("HEADER FOUND variant " + allow + " at " + idx); }
        }
        if (hp >= 0) {
            int codeOff = hp + (file[hp + hdr.length] == 0 ? 0 : 0); // compute below properly
        }

        // 2) instruction list
        Object ac = getField(mb, "code");
        for (Field f : ac.getClass().getDeclaredFields()) {
            f.setAccessible(true);
            Object v = null; try { v = f.get(ac); } catch (Exception e) { }
            System.out.println("AFIELD " + f.getName() + " = " + (v == null ? "null" : v.getClass().getSimpleName() + (v instanceof List ? " size=" + ((List<?>) v).size() : "")));
        }
        List<?> instrs = null;
        for (Field f : ac.getClass().getDeclaredFields()) {
            f.setAccessible(true);
            Object v = f.get(ac);
            if (v instanceof List && ((List<?>) v).size() > 100) { instrs = (List<?>) v; break; }
        }
        if (instrs == null) { System.out.println("NO INSTR LIST FOUND"); return; }

        // header search (correct varint for 3223 = 97 19)
        byte[] hdr2 = new byte[]{(byte)0x98, 0x02, 0x08, 0x0B, 0x03, 0x04, (byte)0x97, 0x19};
        int hp2 = iso(file).indexOf(iso(hdr2));
        System.out.println("HEADER(97 19 variant) at: " + hp2);
        if (hp2 >= 0) {
            int codeStart = hp2 + hdr2.length;
            byte[] region = new byte[code.length];
            System.arraycopy(file, codeStart, region, 0, code.length);
            System.out.println("codeBytes == fileRegion? " + Arrays.equals(code, region));
            StringBuilder sb = new StringBuilder("file region head: ");
            for (int i = 0; i < 48 && i < region.length; i++) sb.append(String.format("%02X ", region[i] & 0xFF));
            System.out.println(sb);
            List<Integer> e8 = findAll(region, new int[]{0xE8, 0x03});
            System.out.println("E8 03 in region: " + e8.size() + " -> " + e8);
        }

        // full instruction dump to file (using def.toString)
        PrintStream ps = new PrintStream(new FileOutputStream("d:\\2026 Projects\\Game\\swf_work\\instrs280.txt"), true, "UTF-8");
        for (int i = 0; i < instrs.size(); i++) {
            Object in = instrs.get(i);
            Object def = getField(in, "definition");
            String name = def == null ? "?" : def.toString();
            int[] ops = (int[]) getField(in, "operands");
            Object addr = getField(in, "address");
            ps.println(i + "\t" + addr + "\t" + name + "\t" + (ops == null ? "" : Arrays.toString(ops)));
        }
        ps.close();
        System.out.println("dumped " + instrs.size() + " instructions to instrs280.txt");

        // candidates: push with operand 1000, pushbyte 0 near getlocal 5
        for (int i = 0; i < instrs.size(); i++) {
            Object in = instrs.get(i);
            Object def = getField(in, "definition");
            String name = def == null ? "?" : def.toString();
            int[] ops = (int[]) getField(in, "operands");
            if (ops == null) continue;
            boolean is1000 = name.toLowerCase().contains("push") && ops.length >= 1 && ops[0] == 1000;
            boolean isPush0 = name.toLowerCase().contains("pushbyte") && ops.length == 1 && ops[0] == 0;
            if (is1000) System.out.println("CAND1000 i=" + i + " addr=" + getField(in, "address") + " " + name + " prev=" + (i > 0 ? String.valueOf(getField(instrs.get(i - 1), "definition")) + Arrays.toString((int[]) getField(instrs.get(i - 1), "operands")) : "") + " next=" + (i + 1 < instrs.size() ? String.valueOf(getField(instrs.get(i + 1), "definition")) : ""));
            if (isPush0 && i >= 2) {
                String p1 = String.valueOf(getField(instrs.get(i - 1), "definition")) + Arrays.toString((int[]) getField(instrs.get(i - 1), "operands"));
                String p2 = String.valueOf(getField(instrs.get(i - 2), "definition")) + Arrays.toString((int[]) getField(instrs.get(i - 2), "operands"));
                System.out.println("CAND0 i=" + i + " addr=" + getField(in, "address") + " prev1=" + p1 + " prev2=" + p2 + " next=" + String.valueOf(getField(instrs.get(i + 1), "definition")));
            }
        }
    }

    static java.util.List<Integer> findAll(byte[] h, int[] pat) {
        java.util.List<Integer> out = new ArrayList<>();
        outer:
        for (int i = 0; i + pat.length <= h.length; i++) {
            for (int j = 0; j < pat.length; j++) if ((h[i + j] & 0xFF) != pat[j]) continue outer;
            out.add(i);
        }
        return out;
    }

    static String iso(byte[] b) { return new String(b, java.nio.charset.Charset.forName("ISO-8859-1")); }

    static byte[] withFlag(byte[] hdr) {
        byte[] o = new byte[hdr.length + 1];
        System.arraycopy(hdr, 0, o, 0, 2);
        o[2] = 0x00;
        System.arraycopy(hdr, 2, o, 3, hdr.length - 2);
        return o;
    }

    static String dumpInstr(Object in) throws Exception {
        StringBuilder sb = new StringBuilder();
        for (Field f : in.getClass().getDeclaredFields()) {
            f.setAccessible(true);
            Object v = f.get(in);
            String s;
            if (v instanceof Object[]) s = Arrays.deepToString((Object[]) v);
            else if (v instanceof int[]) s = Arrays.toString((int[]) v);
            else if (v instanceof long[]) s = Arrays.toString((long[]) v);
            else s = String.valueOf(v);
            if (s.length() > 90) s = s.substring(0, 90) + "...";
            sb.append(f.getName()).append('=').append(s).append(' ');
        }
        return sb.toString();
    }

    static Object getField(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try { Field f = c.getDeclaredField(name); f.setAccessible(true); return f.get(o); } catch (NoSuchFieldException e) { }
            c = c.getSuperclass();
        }
        return null;
    }

    static byte[] readAll(InputStream in) throws IOException {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] b = new byte[1 << 20]; int n;
        while ((n = in.read(b)) > 0) bos.write(b, 0, n);
        in.close();
        return bos.toByteArray();
    }
}
