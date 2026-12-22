// Names.java — resolve multiname indices for given names. Usage: java Names <swf> name1 name2 ...
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.util.*;
public class Names {
    public static void main(String[] args) throws Exception {
        SWF swf = new SWF(new BufferedInputStream(new FileInputStream(args[0])), false);
        ABC abc = null;
        for (Tag tg : swf.getTags()) if (tg instanceof ABCContainerTag) { abc = ((ABCContainerTag) tg).getABC(); break; }
        try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) {}
        Object mns = null;
        for (java.lang.reflect.Method mm : abc.constants.getClass().getMethods())
            if (mm.getName().toLowerCase().contains("multiname") && mm.getParameterTypes().length == 0) System.out.println("METHOD " + mm.getName() + " -> " + mm.getReturnType().getSimpleName());
        for (java.lang.reflect.Field ff : abc.constants.getClass().getDeclaredFields())
            if (ff.getName().toLowerCase().contains("multiname")) { ff.setAccessible(true); System.out.println("FIELD " + ff.getName() + " : " + ff.getType().getSimpleName()); if (ff.getName().equals("multinames")) mns = ff.get(abc.constants); }
        if (mns == null) { try { mns = abc.constants.getClass().getMethod("getMultinameList").invoke(abc.constants); } catch (Exception e) {} }
        int n;
        try { n = (Integer) abc.constants.getClass().getMethod("getMultinameCount").invoke(abc.constants); }
        catch (Exception e) { if (mns == null) { System.out.println("NO COUNT"); return; } n = (mns instanceof List) ? ((List<?>) mns).size() : java.lang.reflect.Array.getLength(mns); }
        System.out.println("multiname pool size=" + n);
        for (int a = 1; a < args.length; a++) {
            String want = args[a];
            StringBuilder sb = new StringBuilder(want + " => ");
            for (int i = 1; i < n; i++) {
                String s;
                try { s = abc.constants.multinameToString(i); } catch (Exception e) { continue; }
                if (s != null && (s.equals("QName(PackageNamespace(\"\"),\"" + want + "\")") || s.endsWith(",\"" + want + "\")"))) sb.append(i).append(" ");
            }
            System.out.println(sb.toString());
        }
    }
}