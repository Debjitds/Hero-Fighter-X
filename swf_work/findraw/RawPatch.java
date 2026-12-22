// RawPatch.java — surgical raw byte-patch of the ORIGINAL swf (no ffdec writing).
// Site1: pushshort 1000 (11 E8 03) -> pushint idx330=60000 (12 CA 02), size same.
// Site2: pushbyte 0 (25 00) -> pushint idx330 (12 CA 02), +1 byte, branches crossing fixed.
// Uses ffdec lib READ-ONLY to enumerate body 280 instructions (displacements/opcodes).
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class RawPatch {
    static byte[] file;

    public static void main(String[] args) throws Exception {
        file = readAll(new FileInputStream(args[0]));
        int bodyIndex = Integer.parseInt(args[1]);
        long pushintIdx = Long.parseLong(args[2]); // pool index to reference

        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) {
            if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; }
        }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        MethodBody mb = abc.bodies.get(bodyIndex);
        byte[] code = (byte[]) getField(mb, "codeBytes");
        System.out.println("body " + bodyIndex + " codeBytes.len=" + code.length);

        // verify patterns exist
        int s1 = findSeq(code, new int[]{0xA3, 0x25, 0x00, 0x11, 0xE8, 0x03});
        int s1b = findAll(code, new int[]{0xA3, 0x25, 0x00, 0x11, 0xE8, 0x03}).size();
        int s2 = findSeq(code, new int[]{0xA3, 0xA6, 0x05, 0x25, 0x00});
        int s2b = findAll(code, new int[]{0xA3, 0xA6, 0x05, 0x25, 0x00}).size();
        System.out.println("site1 hits=" + s1b + " first@" + s1 + " | site2 hits=" + s2b + " first@" + s2);
        {
            System.out.println("=== PROBE MODE ===");
            StringBuilder sb = new StringBuilder("code head: ");
            for (int i = 0; i < 48 && i < code.length; i++) sb.append(String.format("%02X ", code[i] & 0xFF));
            System.out.println(sb.toString());
            List<Integer> e8 = findAll(code, new int[]{0xE8, 0x03});
            System.out.println("E8 03 pairs: " + e8.size());
            for (Integer off : e8) {
                StringBuilder sb2 = new StringBuilder("@" + off + ": ");
                for (int i = Math.max(0, off - 4); i < Math.min(code.length, off + 6); i++) sb2.append(String.format("%02X ", code[i] & 0xFF));
                System.out.println(sb2.toString());
            }
            Object ac = getField(mb, "code");
            System.out.println("code class: " + ac.getClass().getName());
            for (java.lang.reflect.Constructor<?> cc : ac.getClass().getConstructors()) {
                System.out.println("CTOR: " + cc + " | " + java.util.Arrays.toString(cc.getParameterTypes()));
            }
            for (java.lang.reflect.Method mm : ac.getClass().getDeclaredMethods()) {
                System.out.println("DECLMETHOD: " + mm.getName() + java.util.Arrays.toString(mm.getParameterTypes()) + " -> " + mm.getReturnType().getSimpleName());
            }
            byte[] gb = null;
            try { gb = (byte[]) ac.getClass().getMethod("getBytes").invoke(ac); } catch (Exception e) { }
            if (gb != null) {
                System.out.println("getBytes len=" + gb.length + " sameAsField=" + java.util.Arrays.equals(gb, code));
                StringBuilder sb3 = new StringBuilder("gb head: ");
                for (int i = 0; i < 48 && i < gb.length; i++) sb3.append(String.format("%02X ", gb[i] & 0xFF));
                System.out.println(sb3.toString());
            }
            return;
        }
    }

    static int findSeq(byte[] h, int[] pat) {
        List<Integer> l = findAll(h, pat);
        return l.isEmpty() ? -1 : l.get(0);
    }

    static List<Integer> findAll(byte[] h, int[] pat) {
        List<Integer> out = new ArrayList<>();
        outer:
        for (int i = 0; i + pat.length <= h.length; i++) {
            for (int j = 0; j < pat.length; j++) {
                if ((h[i + j] & 0xFF) != pat[j]) continue outer;
            }
            out.add(i);
        }
        return out;
    }

    static Object getField(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try { Field f = c.getDeclaredField(name); f.setAccessible(true); return f.get(o); } catch (NoSuchFieldException e) { }
            c = c.getSuperclass();
        }
        try { return o.getClass().getMethod(name).invoke(o); } catch (Exception e) { }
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
