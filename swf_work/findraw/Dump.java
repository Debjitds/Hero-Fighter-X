// Dump.java — READ-ONLY ffdec model probe. Dumps instructions of every method whose
// name equals args[1], with absolute file offset + raw opcode bytes, to <outdir>/body<idx>.txt.
// Usage: java Dump <swf> <exactMethodName> <outdir>
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.abc.types.traits.Trait;
import com.jpexs.decompiler.flash.abc.types.traits.TraitMethodGetterSetter;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class Dump {
    static byte[] file;
    public static void main(String[] args) throws Exception {
        file = readAll(new FileInputStream(args[0]));
        String target = args[1];
        String outdir = args[2];
        new File(outdir).mkdirs();
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        int abcNum = 0;
        for (Tag tg : swf.getTags()) {
            if (!(tg instanceof ABCContainerTag)) continue;
            ABC abc = ((ABCContainerTag) tg).getABC();
            try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) {}
            List<Trait> all = new ArrayList<>();
            for (Object si : abc.script_info) all.addAll(collectTraits(si));
            for (Object ci : abc.class_info) all.addAll(collectTraits(ci));
            // instance traits with class-name context
            Map<Trait,String> ctx = new HashMap<>();
            for (Object ii : abc.instance_info) {
                String cn = "?";
                try {
                    Object ni = getField(ii, "name_index");
                    if (ni instanceof Integer) cn = abc.constants.multinameToString((Integer) ni);
                } catch (Exception e) {}
                List<Trait> ts = collectTraits(ii);
                for (Trait t : ts) { ctx.put(t, cn); all.add(t); }
            }
            for (Trait tr : all) {
                if (!(tr instanceof TraitMethodGetterSetter)) continue;
                String nm;
                try { nm = abc.constants.multinameToString(tr.name_index); } catch (Exception e) { continue; }
                if (nm == null || !nm.contains(target)) continue;
                int mIdx = ((TraitMethodGetterSetter) tr).method_info;
                for (int b = 0; b < abc.bodies.size(); b++) {
                    MethodBody mb = abc.bodies.get(b);
                    if (mb.method_info != mIdx) continue;
                    String className = ctx.containsKey(tr) ? ctx.get(tr) : "(static/script)";
                    dumpBody(abc, mb, b, abcNum, className, nm, outdir);
                }
            }
            abcNum++;
        }
        System.out.println("DONE");
    }

    static void dumpBody(ABC abc, MethodBody mb, int b, int abcNum, String className, String nm, String outdir) throws Exception {
        byte[] code = (byte[]) getField(mb, "codeBytes");
        // locate codeStart in raw file by searching first 48 bytes of code
        int preLen = Math.min(48, code.length);
        byte[] pre = Arrays.copyOf(code, preLen);
        int codeStart = indexOf(file, pre);
        int hits = countOf(file, pre);
        System.out.println("BODY=" + b + " abc#" + abcNum + " class=" + className + " method=" + nm
            + " codeLen=" + code.length + " codeStart=" + codeStart + " prefixHits=" + hits);
        Object ac = getField(mb, "code");
        List<?> instrs = null;
        for (Field f : ac.getClass().getDeclaredFields()) {
            f.setAccessible(true);
            Object v = f.get(ac);
            if (v instanceof List && ((List<?>) v).size() > 50) { instrs = (List<?>) v; break; }
        }
        if (instrs == null) { System.out.println("  NO INSTR LIST"); return; }
        Object in0 = instrs.get(0);
        System.out.println("  INSTR0 class=" + in0.getClass().getName());
        for (Class<?> cc = in0.getClass(); cc != null; cc = cc.getSuperclass())
            for (Field f : cc.getDeclaredFields()) { f.setAccessible(true); Object vv = null; try { vv = f.get(in0); } catch (Exception e) {} System.out.println("    IFIELD " + f.getName() + " : " + f.getType().getSimpleName() + " = " + vv); }
        try { System.out.println("  multiname[5441]=" + abc.constants.multinameToString(5441)); } catch (Exception e) {}
        PrintStream ps = new PrintStream(new FileOutputStream(outdir + "/body" + b + ".txt"), true, "UTF-8");
        ps.println("# BODY=" + b + " class=" + className + " method=" + nm + " codeLen=" + code.length + " codeStart=" + codeStart);
        for (int i = 0; i < instrs.size(); i++) {
            Object in = instrs.get(i);
            Object def = getField(in, "definition");
            String name = def == null ? "?" : def.toString();
            int[] ops = (int[]) getField(in, "operands");
            Object addrO = getField(in, "address");
            int addr = addrO instanceof Long ? ((Long) addrO).intValue() : (addrO instanceof Integer ? (Integer) addrO : -1);
            int nextAddr = code.length;
            if (i + 1 < instrs.size()) {
                Object na = getField(instrs.get(i + 1), "address");
                if (na instanceof Long) nextAddr = ((Long) na).intValue(); else if (na instanceof Integer) nextAddr = (Integer) na;
            }
            StringBuilder hex = new StringBuilder();
            if (addr >= 0) for (int k = addr; k < nextAddr && k < code.length; k++) hex.append(String.format("%02X ", code[k] & 0xFF));
            int abs = codeStart >= 0 ? codeStart + addr : -1;
            ps.println(i + "\t" + addr + "\t" + abs + "\t" + hex.toString().trim() + "\t" + name + "\t" + (ops == null ? "" : Arrays.toString(ops)));
        }
        ps.close();
        System.out.println("  dumped " + instrs.size() + " instrs -> " + outdir + "/body" + b + ".txt");
    }

    static List<Trait> collectTraits(Object holder) {
        List<Trait> out = new ArrayList<>();
        Object v = null;
        try { v = holder.getClass().getMethod("traits").invoke(holder); } catch (Exception e) {}
        if (v == null) {
            for (Field f : holder.getClass().getDeclaredFields()) {
                if (f.getName().equals("traits") || f.getName().equals("static_traits") || f.getName().equals("instance_traits")) {
                    f.setAccessible(true); try { v = f.get(holder); } catch (Exception e) {} break;
                }
            }
        }
        if (v != null && !(v instanceof Trait[]) && !(v instanceof List)) {
            try { Object v2 = v.getClass().getMethod("traits").invoke(v); if (v2 != null) v = v2; }
            catch (Exception e) {
                for (Field f2 : v.getClass().getDeclaredFields()) {
                    if (f2.getName().equals("traits")) { f2.setAccessible(true); try { Object v2 = f2.get(v); if (v2 != null) v = v2; } catch (Exception e2) {} break; }
                }
            }
        }
        if (v instanceof Trait[]) { for (Trait t : (Trait[]) v) if (t != null) out.add(t); }
        else if (v instanceof List) { for (Object o : (List<?>) v) if (o instanceof Trait) out.add((Trait) o); }
        return out;
    }
    static int indexOf(byte[] h, byte[] n) { String s = iso(n); return iso(h).indexOf(s); }
    static int countOf(byte[] h, byte[] n) { String s = iso(n), hay = iso(h); int c = 0, f = 0; while (true) { int i = hay.indexOf(s, f); if (i < 0) break; c++; f = i + 1; } return c; }
    static String iso(byte[] b) { return new String(b, java.nio.charset.Charset.forName("ISO-8859-1")); }
    static Object getField(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) { try { Field f = c.getDeclaredField(name); f.setAccessible(true); return f.get(o); } catch (NoSuchFieldException e) {} c = c.getSuperclass(); }
        return null;
    }
    static byte[] readAll(InputStream in) throws IOException {
        ByteArrayOutputStream bos = new ByteArrayOutputStream(); byte[] b = new byte[1 << 20]; int n;
        while ((n = in.read(b)) > 0) bos.write(b, 0, n); in.close(); return bos.toByteArray();
    }
}