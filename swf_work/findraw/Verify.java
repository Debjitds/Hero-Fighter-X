import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class Verify {
    public static void main(String[] args) throws Exception {
        if (args.length==2) { verifyChMp(args[0],args[1]); return; }
        byte[] file = readAll(new FileInputStream(args[0]));
        int bodyIdx = Integer.parseInt(args[1]);
        SWF swf = new SWF(new BufferedInputStream(new ByteArrayInputStream(file)), false);
        ABC abc=null; for(Tag tg:swf.getTags()) if(tg instanceof ABCContainerTag){abc=((ABCContainerTag)tg).getABC();break;}
        try{abc.getClass().getMethod("loadFullInformation").invoke(abc);}catch(Exception e){}
        MethodBody mb=abc.bodies.get(bodyIdx);
        byte[] code=(byte[])getField(mb,"codeBytes");
        System.out.println("body"+bodyIdx+" codeLen="+code.length);
        Object ac=getField(mb,"code");
        List<?> instrs=null;
        for(Field f:ac.getClass().getDeclaredFields()){f.setAccessible(true);Object v=f.get(ac);if(v instanceof List&&((List<?>)v).size()>50){instrs=(List<?>)v;break;}}
        TreeSet<Integer> addrs=new TreeSet<>();
        List<Object[]> br=new ArrayList<>();
        for(int i=0;i<instrs.size();i++){
            Object in=instrs.get(i); int addr=addrOf(in); addrs.add(addr);
            String name=String.valueOf(getField(in,"definition"));
            int next=(i+1<instrs.size())?addrOf(instrs.get(i+1)):code.length;
            if(name.contains("offset(S24)")){int[] ops=(int[])getField(in,"operands");br.add(new Object[]{addr,next-addr,ops[0],name});}
        }
        addrs.add(code.length);
        int bad=0;
        for(Object[] b:br){int addr=(Integer)b[0],len=(Integer)b[1],disp=(Integer)b[2];int target=addr+len+disp;
            if(!addrs.contains(target)){bad++;System.out.println("BAD TARGET branch@"+addr+" "+b[3]+" disp="+disp+" target="+target+" (not instr boundary)");}}
        System.out.println("branches="+br.size()+" invalidTargets="+bad);
        // print region around insertion
        int lo=Integer.parseInt(args[2]), hi=Integer.parseInt(args[3]);
        for(int i=0;i<instrs.size();i++){Object in=instrs.get(i);int addr=addrOf(in);if(addr<lo||addr>hi)continue;
            int next=(i+1<instrs.size())?addrOf(instrs.get(i+1)):code.length;
            StringBuilder hex=new StringBuilder();for(int k=addr;k<next;k++)hex.append(String.format("%02X ",code[k]&0xFF));
            int[] ops=(int[])getField(in,"operands");
            System.out.println(i+"\t"+addr+"\t"+hex.toString().trim()+"\t"+getField(in,"definition")+"\t"+(ops==null?"":Arrays.toString(ops)));}
    }
    static void verifyChMp(String basePath,String modPath) throws Exception {
        byte[] base=readAll(new FileInputStream(basePath)), mod=readAll(new FileInputStream(modPath));
        ABC old=load(base), now=load(mod);
        int[][] guarded={{1433,163},{1498,72,205},{1551,16002,17378,23563,23961}};
        byte[] guard=hex("D0 66 A4 02 24 00 15 03 00 00 29 24 00");
        Map<Integer,int[]> sites=new TreeMap<>();
        for(int[] v:guarded) sites.put(v[0],Arrays.copyOfRange(v,1,v.length));
        Map<Integer,Integer> drain=new TreeMap<>(); drain.put(445,8108); drain.put(451,2205);
        check(old.bodies.size()==now.bodies.size(),"body count");
        List<int[]> rawRanges=new ArrayList<>();
        int changed=0, testedGuards=0, checkedBranches=0;
        for(int b=0;b<old.bodies.size();b++) {
            MethodBody om=old.bodies.get(b), nm=now.bodies.get(b);
            byte[] x=(byte[])getField(om,"codeBytes"), y=(byte[])getField(nm,"codeBytes");
            check(om.method_info==nm.method_info && om.max_regs==nm.max_regs
                && om.init_scope_depth==nm.init_scope_depth && om.max_scope_depth==nm.max_scope_depth,"method metadata "+b);
            int[] ps=sites.get(b);
            int growth=ps==null?0:guard.length*ps.length;
            check(nm.max_stack==om.max_stack+(ps==null?0:2),"stack budget "+b);
            check(y.length==x.length+growth,"code length "+b);
            if(ps==null && !drain.containsKey(b) && b!=180) {
                check(Arrays.equals(x,y),"unrelated body "+b); continue;
            }
            changed++;
            byte[] expected=x.clone();
            if(b==180) { check(x[361]==0x26,"old selection flag"); expected[361]=0x27; }
            if(drain.containsKey(b)) { int p=drain.get(b); check((x[p]&255)==0xA1,"old hit drain"); expected[p]=0x29; }
            if(ps==null) check(Arrays.equals(expected,y),"non-guard method scope "+b);
            else {
                List<?> oi=list(om), ni=list(nm);
                int niPos=0;
                Map<Integer,Integer> oldOrd=new HashMap<>();
                for(int i=0;i<oi.size();i++) oldOrd.put(addrOf(oi.get(i)),i);
                for(int i=0;i<oi.size();i++) {
                    Object in=oi.get(i); int a=addrOf(in);
                    boolean insert=Arrays.binarySearch(ps,a)>=0;
                    if(insert) {
                        int start=addrOf(ni.get(niPos));
                        check(region(y,start,guard),"guard bytes body "+b+" @"+a);
                        int end=start+guard.length;
                        while(niPos<ni.size() && addrOf(ni.get(niPos))<end) niPos++;
                        check(niPos<ni.size() && addrOf(ni.get(niPos))==end,"guard boundary");
                        testGuard(Arrays.copyOfRange(y,start,end)); testedGuards++;
                    }
                    check(niPos<ni.size(),"instruction count");
                    int na=addrOf(ni.get(niPos++));
                    int len=(i+1<oi.size()?addrOf(oi.get(i+1)):x.length)-a;
                    check(na==mapped(a,ps,true,guard.length),"instruction address");
                    int op=x[a]&255;
                    if(op>=0x0C && op<=0x1A) {
                        int target=a+4+s24(x,a+1);
                        check(oldOrd.containsKey(target)||target==x.length,"old branch target");
                        check(y[na]==x[a] && na+4+s24(y,na+1)==mapped(target,ps,false,guard.length),"branch destination changed");
                        checkedBranches++;
                    } else check(Arrays.equals(Arrays.copyOfRange(x,a,a+len),Arrays.copyOfRange(y,na,na+len)),"original instruction changed "+b+" @"+a);
                }
                check(niPos==ni.size(),"extra instructions");
            }
            byte[] oh=header(om,x.length), nh=header(nm,y.length);
            int off=offset(base,join(oh,x)), nOff=offset(mod,join(nh,y));
            rawRanges.add(new int[]{off,off+oh.length+x.length,nOff,nOff+nh.length+y.length});
        }
        // A raw prefix/tail comparison proves pools, signatures, all other tags and assets unchanged.
        rawRanges.sort(Comparator.comparingInt(r->r[0]));
        int a=0,c=0;
        for(int[] r:rawRanges) {
            check(r[0]-a==r[2]-c,"unexpected gap growth");
            for(int i=0;i<r[0]-a;i++) {
                int p=a+i;
                if((p>=4&&p<8)||(p>=33623966&&p<33623970)) continue;
                check(base[p]==mod[c+i],"unexpected raw-byte difference "+p);
            }
            a=r[1]; c=r[3];
        }
        check(base.length-a==mod.length-c,"tail length");
        for(;a<base.length;a++,c++) check(base[a]==mod[c],"tail content");
        check(i32(mod,4)==mod.length && mod.length-base.length==91,"SWF length");
        check(i32(mod,33623966)==i32(base,33623966)+91,"ABC length");
        check(changed==6 && testedGuards==7,"coverage counts");
        System.out.println("STRICT VERIFY PASS: 6/"+old.bodies.size()+" bodies changed; 7 player guards; 2 pre-existing player-only drains suppressed.");
        System.out.println("Preserved "+checkedBranches+" original branch destinations; all other SWF bytes unchanged except length fields.");
        System.out.println("Guard simulation PASS: con -3,-2,-1 retains original AI costs; con 0,1,2 pays zero through 1000 repeated uses each.");
    }
    static void testGuard(byte[] code) {
        for(int con:new int[]{-3,-2,-1,0,1,2}) for(double cost:new double[]{1,20,150,500,750}) {
            double mp=10000;
            for(int n=0;n<1000;n++) {
                List<Double> stack=new ArrayList<>(Arrays.asList(-999.0,mp,cost));
                int p=0;
                while(p<code.length) {
                    int op=code[p++]&255;
                    if(op==0xD0) stack.add((double)con);
                    else if(op==0x66) { check((code[p]&255)==0xA4 && code[p+1]==2,"con operand"); p+=2; }
                    else if(op==0x24) stack.add((double)code[p++]);
                    else if(op==0x15) { double r=stack.remove(stack.size()-1),l=stack.remove(stack.size()-1); int d=s24(code,p); p+=3; if(l<r) p+=d; }
                    else if(op==0x29) stack.remove(stack.size()-1);
                    else throw new IllegalStateException("Unexpected guard opcode "+op);
                }
                check(stack.size()==3 && stack.get(0)==-999.0 && stack.get(1)==mp,"guard stack preservation");
                double actualCost=stack.get(2); check(actualCost==(con<0?cost:0),"wrong MP cost");
                double result=mp-actualCost;
                check(result==(con<0?mp-cost:mp),"wrong side behavior"); mp=result;
            }
        }
    }
    static int mapped(int p,int[] sites,boolean source,int n) { int v=p; for(int s:sites) if(p>s||(source&&p==s))v+=n; return v; }
    static byte[] header(MethodBody m,int size) { ByteArrayOutputStream out=new ByteArrayOutputStream(); for(int v:new int[]{m.method_info,m.max_stack,m.max_regs,m.init_scope_depth,m.max_scope_depth,size}) { do {int b=v&127;v>>>=7;out.write(b|(v==0?0:128));}while(v!=0); } return out.toByteArray(); }
    static byte[] join(byte[] a,byte[] b) throws IOException {ByteArrayOutputStream out=new ByteArrayOutputStream();out.write(a);out.write(b);return out.toByteArray();}
    static int offset(byte[] data,byte[] pattern) {String h=new String(data,java.nio.charset.StandardCharsets.ISO_8859_1),n=new String(pattern,java.nio.charset.StandardCharsets.ISO_8859_1);int at=h.indexOf(n);check(at>=0&&h.indexOf(n,at+1)<0,"nonunique record");return at;}
    static List<?> list(MethodBody m)throws Exception{return (List<?>)getField(m.getCode(),"code");}
    static ABC load(byte[] f)throws Exception{SWF s=new SWF(new ByteArrayInputStream(f),false);for(Tag t:s.getTags())if(t instanceof ABCContainerTag)return ((ABCContainerTag)t).getABC();throw new IllegalStateException("No ABC");}
    static boolean region(byte[] data,int at,byte[] p){return at>=0&&at+p.length<=data.length&&Arrays.equals(Arrays.copyOfRange(data,at,at+p.length),p);}
    static byte[] hex(String s){String[] parts=s.split(" ");byte[] b=new byte[parts.length];for(int i=0;i<b.length;i++)b[i]=(byte)Integer.parseInt(parts[i],16);return b;}
    static int s24(byte[] b,int o){int v=(b[o]&255)|((b[o+1]&255)<<8)|((b[o+2]&255)<<16);return (v<<8)>>8;}
    static int i32(byte[] b,int o){return (b[o]&255)|((b[o+1]&255)<<8)|((b[o+2]&255)<<16)|((b[o+3]&255)<<24);}
    static void check(boolean ok,String message){if(!ok)throw new IllegalStateException(message);}
    static int addrOf(Object in)throws Exception{Object a=getField(in,"address");if(a instanceof Long)return((Long)a).intValue();return(Integer)a;}
    static Object getField(Object o,String n)throws Exception{Class<?> c=o.getClass();while(c!=null){try{Field f=c.getDeclaredField(n);f.setAccessible(true);return f.get(o);}catch(NoSuchFieldException e){}c=c.getSuperclass();}return null;}
    static byte[] readAll(InputStream in)throws IOException{ByteArrayOutputStream b=new ByteArrayOutputStream();byte[]buf=new byte[1<<20];int n;while((n=in.read(buf))>0)b.write(buf,0,n);in.close();return b.toByteArray();}
}