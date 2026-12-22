// MnDebug.java — inspect ABC ConstantPool structure for multiname access
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class MnDebug {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) { if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; } }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        Object consts = abc.constants;
        System.out.println("ConstantPool fields:");
        for (Field f : consts.getClass().getDeclaredFields()) {
            Object v = null;
            try { f.setAccessible(true); v = f.get(consts); } catch (Exception e) { }
            String kind = v == null ? "null" : (v instanceof List ? "List(" + ((List<?>) v).size() + ")" : v.getClass().getSimpleName());
            System.out.println("  " + f.getName() + " = " + kind);
        }

        // take a multiname object and inspect its fields/methods
        Object cmn = getField(consts, "constant_multiname");
        if (cmn instanceof List && ((List<?>) cmn).size() > 5) {
            Object mn = ((List<?>) cmn).get(5);
            System.out.println("Multiname class: " + mn.getClass().getName());
            System.out.println("Multiname fields:");
            for (Field f : mn.getClass().getDeclaredFields()) {
                f.setAccessible(true);
                Object v = f.get(mn);
                System.out.println("  " + f.getName() + " = " + (v instanceof Integer ? v : String.valueOf(v).substring(0, Math.min(60, String.valueOf(v).length()))));
            }
            System.out.println("Multiname methods:");
            for (java.lang.reflect.Method m : mn.getClass().getMethods()) {
                if (m.getParameterCount() == 0 && !m.getName().startsWith("get") && !m.getName().startsWith("is") && !m.getName().equals("toString") && !m.getName().equals("hashCode") && !m.getName().equals("getClass")) System.out.println("  " + m.getName() + "()");
                if (m.getName().equals("getName") || m.getName().equals("toString")) System.out.println("  (has) " + m.getName() + "()");
            }
            System.out.println("toString: " + mn);
        }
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
