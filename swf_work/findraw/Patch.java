// Patch.java — raw byte patcher (NO ffdec writing). Builds HeroFighterX mod SWF from v6.swf.
// Change1: flip not_allow_choose_enemy pushtrue->pushfalse (abs 34124683, 26->27).
// Change2: insert 18-byte player-only MP refill (if(con>=0){mp=mMp}) at relAddr 17798 in
//          ObjH.Run (body1551, codeStart 34459577), with S24 branch fixups + header updates.
import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.*;
import java.lang.reflect.Field;
import java.util.*;

public class Patch {
    static byte[] file;
    // Current build prevents costs at each subtraction, not by a per-frame refill.
    static final int CHANGE1_ABS = 34124683;
    static final int MP = 317, CON = 292;
    // Stack on entry: [receiver, oldMP, cost]. AI retains cost; player replaces cost with 0.
    static final byte[] GUARD = hex("D0 66 A4 02 24 00 15 03 00 00 29 24 00");
    static class Edit {
        final int at, remove;
        final byte[] data;
        Edit(int at, int remove, byte[] data) { this.at=at; this.remove=remove; this.data=data; }
    }

    public static void main(String[] args) throws Exception {
        if (args.length != 2) throw new IllegalArgumentException("Patch <unlock-base.swf> <output.swf>");
        file = readAll(new FileInputStream(args[0]));
        require(file.length == 35001258 && regionEquals(file,0,hex("46 57 53")), "Unexpected base SWF");
        require(readI32(file,4)==file.length && file[34158228]==1, "Unlock base/length mismatch");
        byte[] ctx = hex("5E C1 2A 26 61 C1 2A");
        require(regionEquals(file,CHANGE1_ABS-3,ctx) && countOf(file,ctx)==1, "Mirror gate mismatch");
        ABC abc = readABC(file);
        require(abc.constants.multinameToString(MP).equals("QName(PackageNamespace(\"\"),\"mp\")"), "mp name mismatch");
        require(abc.constants.multinameToString(CON).equals("QName(PackageNamespace(\"\"),\"con\")"), "con name mismatch");
        List<Edit> edits = new ArrayList<>();
        edits.add(new Edit(CHANGE1_ABS,1,hex("27")));
        Map<Integer,String> owners = methodOwners(abc);
        int heroCosts=0, drainCosts=0;
        Map<Integer,Integer> costCounts = new TreeMap<>();
        for (int b=0;b<abc.bodies.size();b++) {
            MethodBody mb=abc.bodies.get(b);
            String owner=owners.get(mb.method_info);
            boolean hero="QName(PackageNamespace(\"Game\"),\"ObjH\")".equals(owner);
            boolean world="QName(PackageNamespace(\"Game\"),\"World\")".equals(owner);
            if (!hero && !world) continue;
            byte[] code=(byte[])getField(mb,"codeBytes");
            List<?> ins=instructions(mb);
            List<Integer> sites=new ArrayList<>();
            for (int i=1;i<ins.size();i++) {
                Object store=ins.get(i), prev=ins.get(i-1);
                int op=code[addrOf(store)] & 255;
                int[] operands=(int[])getField(store,"operands");
                if ((op==0x61 || op==0x68) && operands!=null && operands[0]==MP
                    && (code[addrOf(prev)]&255)==0xA1) sites.add(addrOf(prev));
            }
            if (sites.isEmpty()) continue;
            int codeStart=uniqueOffset(file,code);
            costCounts.put(b,sites.size());
            System.out.println("BODY "+b+" "+owner+" MP cost sites="+sites);
            if (world) {
                // Both World drain sites are already restricted to victim.con >= 0.
                for (int site:sites) edits.add(new Edit(codeStart+site,1,hex("29")));
                drainCosts+=sites.size();
                continue;
            }
            require(mb.exceptions.length==0,"Exception table requires relocation in body "+b);
            byte[] oldHeader=header(mb,code.length,mb.max_stack);
            int headerStart=codeStart-oldHeader.length;
            require(regionEquals(file,headerStart,oldHeader),"Method header mismatch "+b);
            List<Edit> codeEdits=new ArrayList<>();
            for (int site:sites) codeEdits.add(new Edit(site,0,GUARD));
            byte[] newCode=apply(code,codeEdits);
            int branches=0;
            for (int i=0;i<ins.size();i++) {
                Object in=ins.get(i);
                int addr=addrOf(in), opcode=code[addr]&255;
                require(opcode!=0x1B,"Switch relocation not implemented");
                if (opcode>=0x0C && opcode<=0x1A) {
                    int target=addr+4+readS24(code,addr+1);
                    int newAddr=shift(addr,sites,true), newTarget=shift(target,sites,false);
                    writeS24(newCode,newAddr+1,newTarget-(newAddr+4));
                    branches++;
                }
            }
            byte[] newHeader=header(mb,newCode.length,mb.max_stack+2);
            edits.add(new Edit(headerStart,oldHeader.length+code.length,concat(newHeader,newCode)));
            heroCosts+=sites.size();
            System.out.println("  code "+code.length+" -> "+newCode.length+", branches remapped="+branches);
        }
        require(heroCosts==7 && drainCosts==2,"Expected 7 hero costs and 2 player-only hit drains, got "+heroCosts+"/"+drainCosts);
        int delta=0; for(Edit e:edits) delta+=e.data.length-e.remove;
        int pos=swfHeaderSize(file), tagLenOff=-1;
        while(pos<file.length) {
            int rec=(file[pos]&255)|((file[pos+1]&255)<<8), len=rec&63;
            boolean lng=len==63; if(lng) len=readI32(file,pos+2);
            if((rec>>6)==82) { require(tagLenOff<0 && lng,"Expected single long DoABC tag"); tagLenOff=pos+2; }
            pos+=(lng?6:2)+len;
            if((rec>>6)==0) break;
        }
        require(tagLenOff>=0,"Missing ABC tag");
        byte[] tagLen=new byte[4], fileLen=new byte[4];
        writeI32(tagLen,0,readI32(file,tagLenOff)+delta); writeI32(fileLen,0,file.length+delta);
        edits.add(new Edit(tagLenOff,4,tagLen)); edits.add(new Edit(4,4,fileLen));
        byte[] result=apply(file,edits);
        verifyResult(abc,readABC(result),costCounts);
        try(FileOutputStream out=new FileOutputStream(args[1])) { out.write(result); }
        System.out.println("PATCH PASS: mirror gate + 7 human-only costs + 2 human-only hit drains; delta="+delta);
    }

    static ABC readABC(byte[] data) throws Exception {
        SWF swf=new SWF(new BufferedInputStream(new ByteArrayInputStream(data)),false);
        for(Tag t:swf.getTags()) if(t instanceof ABCContainerTag) return ((ABCContainerTag)t).getABC();
        throw new IllegalStateException("No ABC");
    }
    static Map<Integer,String> methodOwners(ABC abc) throws Exception {
        Map<Integer,String> out=new HashMap<>();
        for(Object instance:abc.instance_info) {
            String name=abc.constants.multinameToString((Integer)getField(instance,"name_index"));
            Object holder=getField(instance,"instance_traits");
            for(Object trait:(List<?>)getField(holder,"traits")) {
                Object idx=getField(trait,"method_info");
                if(idx instanceof Integer) out.put((Integer)idx,name);
            }
        }
        return out;
    }
    static List<?> instructions(MethodBody mb) throws Exception {
        // getCode initializes the decoder without serializing the SWF.
        Object ac=mb.getCode();
        return (List<?>)getField(ac,"code");
    }
    static byte[] header(MethodBody mb,int size,int stack) throws IOException {
        ByteArrayOutputStream out=new ByteArrayOutputStream();
        for(int v:new int[]{mb.method_info,stack,mb.max_regs,mb.init_scope_depth,mb.max_scope_depth,size}) out.write(u30(v));
        return out.toByteArray();
    }
    static byte[] u30(int v) {
        ByteArrayOutputStream out=new ByteArrayOutputStream();
        do { int b=v&127; v>>>=7; out.write(b|(v>0?128:0)); } while(v>0);
        return out.toByteArray();
    }
    static int shift(int old,List<Integer> sites,boolean source) {
        int result=old;
        for(int p:sites) if(old>p || (source && old==p)) result+=GUARD.length;
        return result;
    }
    static int uniqueOffset(byte[] data,byte[] needle) {
        String hay=iso(data), n=iso(needle); int at=hay.indexOf(n);
        require(at>=0 && hay.indexOf(n,at+1)<0,"Ambiguous/missing code bytes"); return at;
    }
    static byte[] concat(byte[] a,byte[] b) throws IOException {
        ByteArrayOutputStream out=new ByteArrayOutputStream(); out.write(a); out.write(b); return out.toByteArray();
    }
    static byte[] apply(byte[] input,List<Edit> edits) throws IOException {
        edits.sort(Comparator.comparingInt(e->e.at));
        ByteArrayOutputStream out=new ByteArrayOutputStream(); int at=0;
        for(Edit e:edits) {
            require(e.at>=at && e.at+e.remove<=input.length,"Overlapping/out-of-bounds edit");
            out.write(input,at,e.at-at); out.write(e.data); at=e.at+e.remove;
        }
        out.write(input,at,input.length-at); return out.toByteArray();
    }
    static void verifyResult(ABC before,ABC after,Map<Integer,Integer> costs) throws Exception {
        require(before.bodies.size()==after.bodies.size() && before.method_info.size()==after.method_info.size(),"ABC table counts changed");
        int changed=0;
        for(int i=0;i<before.bodies.size();i++) {
            MethodBody a=before.bodies.get(i), b=after.bodies.get(i);
            byte[] x=(byte[])getField(a,"codeBytes"), y=(byte[])getField(b,"codeBytes");
            require(a.method_info==b.method_info,"Method order changed");
            if(Arrays.equals(x,y)) { require(!costs.containsKey(i) && i!=180,"Expected method was not patched"); continue; }
            require(costs.containsKey(i) || i==180,"Unrelated method changed: "+i);
            changed++;
            List<?> ins=instructions(b); Set<Integer> boundaries=new HashSet<>(); boundaries.add(y.length);
            for(Object in:ins) boundaries.add(addrOf(in));
            for(Object in:ins) {
                int at=addrOf(in), op=y[at]&255;
                if(op>=0x0C && op<=0x1A) require(boundaries.contains(at+4+readS24(y,at+1)),"Invalid branch target in body "+i);
            }
            System.out.println("VERIFY body "+i+": all branch targets on instruction boundaries");
        }
        require(changed==costs.size()+1,"Changed method count mismatch");
    }
    static void require(boolean ok,String message) { if(!ok) throw new IllegalStateException(message); }

    static int swfHeaderSize(byte[] b) {
        // 8 bytes sig+ver+len, then RECT, then frameRate(2)+frameCount(2)
        int first = b[8]&0xFF;
        int nbits = first >> 3;
        int totalBits = 5 + 4*nbits;
        int rectBytes = (totalBits + 7)/8;
        return 8 + rectBytes + 4;
    }
    static int addrOf(Object in) throws Exception {
        Object a = getField(in,"address");
        if (a instanceof Long) return ((Long)a).intValue();
        if (a instanceof Integer) return (Integer)a;
        throw new RuntimeException("addr type "+a);
    }
    static void writeS24(byte[] b, int off, int v) {
        b[off]=(byte)(v&0xFF); b[off+1]=(byte)((v>>8)&0xFF); b[off+2]=(byte)((v>>16)&0xFF);
    }
    static int readS24(byte[] b, int off) {
        int v=(b[off]&0xFF)|((b[off+1]&0xFF)<<8)|((b[off+2]&0xFF)<<16);
        if ((v&0x800000)!=0) v|=0xFF000000; return v;
    }
    static int readI32(byte[] b,int o){return (b[o]&0xFF)|((b[o+1]&0xFF)<<8)|((b[o+2]&0xFF)<<16)|((b[o+3]&0xFF)<<24);}
    static void writeI32(byte[] b,int o,int v){b[o]=(byte)(v&0xFF);b[o+1]=(byte)((v>>8)&0xFF);b[o+2]=(byte)((v>>16)&0xFF);b[o+3]=(byte)((v>>24)&0xFF);}
    static boolean regionEquals(byte[] h,int off,byte[] n){if(off<0||off+n.length>h.length)return false;for(int i=0;i<n.length;i++)if(h[off+i]!=n[i])return false;return true;}
    static int countOf(byte[] h,byte[] n){String s=iso(n),hay=iso(h);int c=0,f=0;while(true){int i=hay.indexOf(s,f);if(i<0)break;c++;f=i+1;}return c;}
    static String iso(byte[] b){return new String(b,java.nio.charset.Charset.forName("ISO-8859-1"));}
    static byte[] hex(String s){String[] p=s.trim().split("\\s+");byte[] o=new byte[p.length];for(int i=0;i<p.length;i++)o[i]=(byte)Integer.parseInt(p[i],16);return o;}
    static String hexStr(byte[] b,int off,int n){StringBuilder sb=new StringBuilder();for(int i=0;i<n;i++)sb.append(String.format("%02X ",b[off+i]&0xFF));return sb.toString().trim();}
    static Object getField(Object o,String name)throws Exception{Class<?> c=o.getClass();while(c!=null){try{Field f=c.getDeclaredField(name);f.setAccessible(true);return f.get(o);}catch(NoSuchFieldException e){}c=c.getSuperclass();}return null;}
    static byte[] readAll(InputStream in)throws IOException{ByteArrayOutputStream bos=new ByteArrayOutputStream();byte[] b=new byte[1<<20];int n;while((n=in.read(b))>0)bos.write(b,0,n);in.close();return bos.toByteArray();}
}