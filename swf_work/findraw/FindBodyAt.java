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

public class FindBodyAt {
    static byte[] file;
    public static void main(String[] args) throws Exception {
        long target = Long.parseLong(args[1]);
        int win = 400000;
        file = readAll(new FileInputStream(args[0]));
        int winStart = (int)Math.max(0, target - win);
        int winEnd = (int)Math.min(file.length, target + win);
        String window = iso(file).substring(winStart, winEnd);
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc=null; for(Tag tg:swf.getTags()) if(tg instanceof ABCContainerTag){abc=((ABCContainerTag)tg).getABC();break;}
        try{abc.getClass().getMethod("loadFullInformation").invoke(abc);}catch(Exception e){}
        for (int b=0;b<abc.bodies.size();b++){
            MethodBody mb=abc.bodies.get(b);
            byte[] code=(byte[])getField(mb,"codeBytes");
            int preLen=Math.min(40,code.length);
            String pre=iso(Arrays.copyOf(code,preLen));
            int rel=window.indexOf(pre);
            if(rel<0) continue;
            int cs=winStart+rel;
            // verify full code matches
            if(cs+code.length>file.length) continue;
            boolean ok=true; for(int i=0;i<code.length;i++){ if(file[cs+i]!=code[i]){ok=false;break;} }
            if(!ok) continue;
            if(target>=cs && target<cs+code.length){
                String nm="body"+b+"(method_info="+mb.method_info+")";
                System.out.println("HIT "+nm+" codeStart="+cs+" codeLen="+code.length+" rel="+(target-cs));
            }
        }
        System.out.println("SCAN DONE");
    }
    static String iso(byte[] b){return new String(b,java.nio.charset.Charset.forName("ISO-8859-1"));}
    static Object getField(Object o,String name)throws Exception{Class<?> c=o.getClass();while(c!=null){try{Field f=c.getDeclaredField(name);f.setAccessible(true);return f.get(o);}catch(NoSuchFieldException e){}c=c.getSuperclass();}return null;}
    static byte[] readAll(InputStream in)throws IOException{ByteArrayOutputStream bos=new ByteArrayOutputStream();byte[] b=new byte[1<<20];int n;while((n=in.read(b))>0)bos.write(b,0,n);in.close();return bos.toByteArray();}
}