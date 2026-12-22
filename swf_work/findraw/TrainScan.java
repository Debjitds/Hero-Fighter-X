// TrainScan.java — locate training-entry patterns and cooldown pattern in raw SWF bytes.
// Pattern A (act0 training, the ONLY one with a requirement):
//   24 01 2A 60 <u30 mn> 24 03 60 <u30 mn> 2C <S1> 2C <S2> 2C <S3> 2C <S4> 2C <S5> 75 05 73 00 2C <S6> 75 01 75 08
//   (pushbyte 1, dup, getlex s_mission, pushbyte 3, getlex no_rule, 5x pushstring enemies,
//    newarray 5, newarray 0, pushstring "village2", newarray 1, newarray 8)
// Pattern B (acts 1,2,3,4,6 training, already -1): 24 01 2A 24 FF 24 FF 60 <u30> 2C ... same tail
// Pattern C (act 5 training, field1=21):          24 01 24 15 24 FF 24 FF 60 <u30> 2C ... same tail
// Cooldown pattern: 25 C0 70 A0  (pushshort 14400, add)
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class TrainScan {
    public static void main(String[] args) throws Exception {
        byte[] f = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(f)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        Object consts = abc.constants;
        Map<String, List<Integer>> strIdx = new HashMap<>();
        Object cs = getField(consts, "constant_string");
        if (cs instanceof List) {
            List<?> l = (List<?>) cs;
            for (int i = 0; i < l.size(); i++) {
                Object v = l.get(i);
                if (v instanceof String) strIdx.computeIfAbsent((String) v, k -> new ArrayList<>()).add(i);
            }
        }
        String[] names = {"z_woman01","z_bandit01","z_swordsman01","z_sorcerer01","z_villager01","village2"};
        int[] S = new int[names.length];
        for (int i = 0; i < names.length; i++) {
            List<Integer> cands = strIdx.get(names[i]);
            if (cands == null || cands.isEmpty()) { System.out.println("NO STRING INDEX for " + names[i]); return; }
            S[i] = cands.get(0);
            System.out.println("string[" + names[i] + "] = " + S[i] + " (candidates " + cands + ")");
        }

        // tail: 2C S1..S5, 55 05 (newarray 5), 55 00 (newarray 0), 2C S6, 55 01, 55 08 (newarray 8)
        List<Object> tail = new ArrayList<>();
        for (int i = 0; i < 5; i++) { tail.add(op(0x2C)); tail.add(u30(S[i])); }
        tail.add(op(0x55)); tail.add(op(0x05));
        tail.add(op(0x55)); tail.add(op(0x00));
        tail.add(op(0x2C)); tail.add(u30(S[5]));
        tail.add(op(0x55)); tail.add(op(0x01));
        tail.add(op(0x55)); tail.add(op(0x08));

        // heads
        List<Object> headA = new ArrayList<>(Arrays.asList(op(0x24), op(0x01), op(0x2A), op(0x60), U30W, op(0x24), op(0x03), op(0x60)));
        List<Object> headB = new ArrayList<>(Arrays.asList(op(0x24), op(0x01), op(0x2A), op(0x24), op(0xFF), op(0x24), op(0xFF), op(0x60)));
        List<Object> headC = new ArrayList<>(Arrays.asList(op(0x24), op(0x01), op(0x24), op(0x15), op(0x24), op(0xFF), op(0x24), op(0xFF), op(0x60)));

        scan(f, "A(act0 req)", headA, tail);
        scan(f, "B(acts1246)", headB, tail);
        scan(f, "C(act5)", headC, tail);
        scan(f, "COOLDOWN", new ArrayList<>(Arrays.asList(op(0x25), op(0xC0), op(0x70), op(0xA0))), Collections.emptyList());
    }

    static final Object U30W = new Object() { public String toString() { return "U30W"; } };
    static Object op(int v) { return v; }
    static List<Integer> u30(int value) {
        List<Integer> out = new ArrayList<>();
        int x = value;
        do {
            int b = x & 0x7F;
            x >>>= 7;
            if (x != 0) b |= 0x80;
            out.add(b);
        } while (x != 0);
        return out;
    }

    static void scan(byte[] f, String label, List<Object> head, List<Object> tail) throws Exception {
        List<Integer> pat = flatten(head, tail);
        List<Integer> hits = new ArrayList<>();
        for (int i = 0; i + pat.size() <= f.length; i++) {
            if (match(f, i, pat)) { hits.add(i); if (hits.size() > 20) break; }
        }
        System.out.println(label + " hits: " + hits);
        for (int h : hits) {
            StringBuilder sb = new StringBuilder("  @" + h + ": ");
            for (int i = h; i < Math.min(h + 40, f.length); i++) sb.append(String.format("%02X ", f[i] & 0xFF));
            System.out.println(sb);
        }
    }

    static List<Integer> flatten(List<Object> head, List<Object> tail) {
        List<Integer> out = new ArrayList<>();
        for (Object o : head) {
            if (o == U30W) { out.add(null); }  // wildcard marker handled in match via special value -1
            else if (o instanceof Integer) out.add((Integer) o);
            else if (o instanceof List) for (Object q : (List<?>) o) out.add((Integer) q);
        }
        // flatten head fully then tail; but U30W marker
        out.clear();
        addAll(out, head);
        addAll(out, tail);
        return out;
    }
    static void addAll(List<Integer> out, List<Object> parts) {
        for (Object o : parts) {
            if (o == U30W) out.add(-1);           // -1 = u30 wildcard
            else if (o instanceof Integer) out.add((Integer) o);
            else if (o instanceof List) for (Object q : (List<?>) o) out.add((Integer) q);
        }
    }

    static boolean match(byte[] f, int pos, List<Integer> pat) {
        int p = pos;
        for (int i = 0; i < pat.size(); i++) {
            Integer e = pat.get(i);
            if (e == null || e == -1) { // u30 wildcard: accept 1..4 bytes
                int len = 0; int q = p;
                while (len < 4) { len++; if ((f[q + len - 1] & 0x80) == 0) break; }
                p += len;
            } else {
                if (p >= f.length || (f[p] & 0xFF) != e) return false;
                p++;
            }
        }
        return true;
    }

    static Object getField(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try { Field fl = c.getDeclaredField(name); fl.setAccessible(true); return fl.get(o); } catch (NoSuchFieldException e) { }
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
