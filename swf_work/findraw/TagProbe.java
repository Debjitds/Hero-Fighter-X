import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class TagProbe {
    public static void main(String[] args) throws Exception {
        byte[] file = readAll(new FileInputStream(args[0]));
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        // SWF fields
        for (Field f : swf.getClass().getDeclaredFields()) {
            f.setAccessible(true);
            Object v = null; try { v = f.get(swf); } catch (Exception e) {}
            String s = String.valueOf(v);
            if (s.length() > 60) s = s.substring(0,60)+"...";
            System.out.println("SWFFIELD " + f.getName() + " : " + f.getType().getSimpleName() + " = " + s);
        }
        System.out.println("=== TAGS ===");
        int i = 0;
        for (Tag tg : swf.getTags()) {
            String cn = tg.getClass().getSimpleName();
            StringBuilder sb = new StringBuilder("TAG#"+i+" "+cn);
            for (Field f : tg.getClass().getDeclaredFields()) {
                String fn = f.getName().toLowerCase();
                if (fn.contains("length") || fn.contains("offset") || fn.contains("type") || fn.contains("position") || fn.contains("size")) {
                    f.setAccessible(true); Object v=null; try{v=f.get(tg);}catch(Exception e){}
                    sb.append(" | ").append(f.getName()).append("=").append(v);
                }
            }
            // methods
            for (String mn : new String[]{"getTagType","getType","getDataLength","getLength","tagType"}) {
                try { Object r = tg.getClass().getMethod(mn).invoke(tg); sb.append(" | ").append(mn).append("=").append(r); } catch (Exception e) {}
            }
            if (tg instanceof ABCContainerTag) sb.append("  <<< ABC CONTAINER");
            System.out.println(sb.toString());
            i++;
        }
    }
    static byte[] readAll(InputStream in) throws IOException {
        ByteArrayOutputStream bos = new ByteArrayOutputStream(); byte[] b=new byte[1<<20]; int n;
        while((n=in.read(b))>0) bos.write(b,0,n); in.close(); return bos.toByteArray();
    }
}