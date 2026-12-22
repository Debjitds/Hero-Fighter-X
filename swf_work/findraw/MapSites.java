// MapSites.java — READ-ONLY stage 1 of raw byte-patch:
// 1) pool indexes of 60000 (int/uint/double)
// 2) pushint convention check via an existing pushint instruction
// 3) body 280 edit-site byte offsets + surrounding hex
// 4) full branch inventory in body 280 (displacement + target) for size fixups
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.abc.avm2.AVM2Code;
import com.jpexs.decompiler.flash.abc.avm2.instructions.AVM2Instruction;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.BufferedInputStream;
import java.io.FileInputStream;
import java.lang.reflect.Field;
import java.util.List;

public class MapSites {
    static String hex(Object o) {
        if (o == null) return "null";
        if (o instanceof byte[]) {
            byte[] b = (byte[]) o;
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < Math.min(b.length, 64); i++) sb.append(String.format("%02X ", b[i] & 0xFF));
            return sb.toString();
        }
        return o.toString();
    }

    public static void main(String[] args) throws Exception {
        SWF swf = new SWF(new BufferedInputStream(new FileInputStream(args[0])), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) {
            if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; }
        }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        List<?> ints = (List<?>) getField(abc.constants, "constant_int");
        List<?> uints = (List<?>) getField(abc.constants, "constant_uint");
        List<?> dbls = (List<?>) getField(abc.constants, "constant_double");
        System.out.println("int count=" + ints.size() + " uint count=" + uints.size() + " double count=" + dbls.size());
        for (int i = 0; i < ints.size(); i++) {
            Object v = ints.get(i);
            if (v != null) { long lv = ((Number) v).longValue(); if (lv == 60000 || lv == 1000 || lv == 60 || lv == 50000) System.out.println("INT[" + i + "]=" + lv); }
        }
        for (int i = 0; i < uints.size(); i++) {
            Object v = uints.get(i);
            if (v != null) { long lv = ((Number) v).longValue(); if (lv == 60000 || lv == 1000 || lv == 60 || lv == 50000) System.out.println("UINT[" + i + "]=" + lv); }
        }
        for (int i = 0; i < dbls.size(); i++) {
            Object v = dbls.get(i);
            if (v != null) { double dv = ((Number) v).doubleValue(); if (dv == 60000.0 || dv == 50000.0) System.out.println("DOUBLE[" + i + "]=" + dv); }
        }

        MethodBody b280 = abc.bodies.get(280);
        byte[] code = (byte[]) getField(b280, "codeBytes");
        System.out.println("body280 method_info=" + b280.method_info + " codeBytes.len=" + code.length);

        // print instruction listing via ffdec's parsed code
        Object ac = getField(b280, "code");
        List<?> instrs = (List<?>) getField(ac, "instructions");
        System.out.println("parsed instructions=" + (instrs == null ? "null" : instrs.size()));
        if (instrs != null) {
            Object sample = instrs.get(0);
            for (Field f : sample.getClass().getDeclaredFields()) System.out.println("INSTRFIELD: " + f.getName() + ":" + f.getType().getSimpleName());
            for (Field f : sample.getClass().getFields()) System.out.println("INSTRPUBFIELD: " + f.getName() + ":" + f.getType().getSimpleName());
        }
        System.out.println("head hex: " + hex(code));
    }

    static Object getField(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try { Field f = c.getDeclaredField(name); f.setAccessible(true); return f.get(o); } catch (NoSuchFieldException e) { }
            try { return o.getClass().getMethod(name).invoke(o); } catch (Exception e) { }
            c = c.getSuperclass();
        }
        return null;
    }
}
