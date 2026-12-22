// MapRaw.java — READ-ONLY use of ffdec lib: dump pool int constants (looking for
// 60000/1000/60/50000), and locate method body 280 (LoadGameSaveData) raw code bytes
// with file offsets, so we can later patch original bytes ourselves.
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.BufferedInputStream;
import java.io.FileInputStream;
import java.lang.reflect.Field;
import java.util.List;

public class MapRaw {
    public static void main(String[] args) throws Exception {
        SWF swf = new SWF(new BufferedInputStream(new FileInputStream(args[0])), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) {
            if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; }
        }
        if (abc == null) { System.out.println("NO ABC"); return; }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }

        Object cst = abc.constants;
        for (Field f : cst.getClass().getDeclaredFields()) {
            System.out.println("CONSTFIELD: " + f.getName() + " : " + f.getType().getSimpleName());
        }
        for (Field f : MethodBody.class.getDeclaredFields()) {
            System.out.println("BODYFIELD: " + f.getName() + " : " + f.getType().getSimpleName());
        }

        // dump int constants values via known accessors (try several names)
        for (String mth : new String[]{"getInteger", "getInt", "getIntConstant", "getLong", "readInteger"}) {
            try { cst.getClass().getMethod(mth, int.class); System.out.println("HAS METHOD: " + mth); } catch (NoSuchMethodException e) { }
        }
        java.lang.reflect.Method gc = null;
        for (java.lang.reflect.Method m : cst.getClass().getMethods()) {
            if (m.getParameterCount() == 0 && (m.getName().equals("getInteger") || m.getName().equals("getInt"))) { System.out.println("ZEROARG: " + m.getName()); }
        }
    }
}
