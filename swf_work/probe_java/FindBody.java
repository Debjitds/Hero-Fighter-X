import com.jpexs.decompiler.flash.SWF;
import com.jpexs.decompiler.flash.abc.ABC;
import com.jpexs.decompiler.flash.abc.types.MethodBody;
import com.jpexs.decompiler.flash.abc.types.traits.Trait;
import com.jpexs.decompiler.flash.abc.types.traits.TraitMethodGetterSetter;
import com.jpexs.decompiler.flash.tags.ABCContainerTag;
import com.jpexs.decompiler.flash.tags.Tag;
import java.io.BufferedInputStream;
import java.io.FileInputStream;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;

public class FindBody {
    static List<Trait> collectTraits(Object holder) {
        List<Trait> out = new ArrayList<>();
        Object v = null;
        try {
            java.lang.reflect.Method g = holder.getClass().getMethod("traits");
            v = g.invoke(holder);
        } catch (Exception e) { }
        if (v == null) {
            try {
                for (Field f : holder.getClass().getDeclaredFields()) {
                    if ((f.getName().equals("traits") || f.getName().equals("static_traits") || f.getName().equals("instance_traits"))) {
                        f.setAccessible(true);
                        v = f.get(holder);
                        break;
                    }
                }
            } catch (Exception e) { }
        }
        if (v != null && !(v instanceof Trait[]) && !(v instanceof List)) {
            // unwrap Traits container
            try {
                java.lang.reflect.Method g2 = v.getClass().getMethod("traits");
                Object v2 = g2.invoke(v);
                if (v2 != null) v = v2;
            } catch (Exception e) {
                try {
                    for (Field f2 : v.getClass().getDeclaredFields()) {
                        if ((f2.getName().equals("traits") || f2.getName().equals("static_traits") || f2.getName().equals("instance_traits") || f2.getName().equals("traits"))) {
                            f2.setAccessible(true);
                            Object v2 = f2.get(v);
                            if (v2 != null) { v = v2; }
                            break;
                        }
                    }
                } catch (Exception e2) { }
            }
        }
        if (v instanceof Trait[]) {
            for (Trait t : (Trait[]) v) {
                if (t != null) out.add(t);
            }
        } else if (v instanceof List) {
            for (Object o : (List<?>) v) {
                if (o instanceof Trait) out.add((Trait) o);
            }
        }
        return out;
    }

    public static void main(String[] args) throws Exception {
        String target = args[1];
        SWF swf = new SWF(new BufferedInputStream(new FileInputStream(args[0])), false);
        int abcNum = 0;
        for (Tag tg : swf.getTags()) {
            if (!(tg instanceof ABCContainerTag)) {
                continue;
            }
            ABC abc = ((ABCContainerTag) tg).getABC();
            try { abc.getClass().getMethod("loadFullInformation").invoke(abc); } catch (Exception e) { }
            List<Trait> all = new ArrayList<>();
            for (Object si : abc.script_info) all.addAll(collectTraits(si));
            for (Object ci : abc.class_info) all.addAll(collectTraits(ci));
            for (Object ii : abc.instance_info) all.addAll(collectTraits(ii));
            if (!abc.class_info.isEmpty()) {
                Object c0 = abc.class_info.get(0);
                StringBuilder sbc = new StringBuilder("class[0] fields: ");
                for (Field f : c0.getClass().getDeclaredFields()) { sbc.append(f.getName()).append("(").append(f.getType().getSimpleName()).append(") "); }
                System.out.println(sbc.toString());
                Object i0 = abc.instance_info.get(0);
                StringBuilder sbi = new StringBuilder("inst[0] fields: ");
                for (Field f : i0.getClass().getDeclaredFields()) { sbi.append(f.getName()).append("(").append(f.getType().getSimpleName()).append(") "); }
                System.out.println(sbi.toString());
            }
            int mgsc = 0;
            for (Trait tr : all) { if (tr instanceof TraitMethodGetterSetter) mgsc++; }
            System.out.println("TraitMethodGetterSetter count=" + mgsc);
            System.out.println("sizes script=" + abc.script_info.size() + " class=" + abc.class_info.size() + " inst=" + abc.instance_info.size());
            if (!abc.script_info.isEmpty()) {
                Object s0 = abc.script_info.get(0);
                StringBuilder sb = new StringBuilder("script[0] fields: ");
                for (Field f : s0.getClass().getDeclaredFields()) { sb.append(f.getName()).append("(").append(f.getType().getSimpleName()).append(") "); }
                System.out.println(sb.toString());
                StringBuilder sb2 = new StringBuilder("script[0] publicfields: ");
                for (Field f : s0.getClass().getFields()) { sb2.append(f.getName()).append(" "); }
                System.out.println(sb2.toString());
                System.out.println("script[0] class = " + s0.getClass().getName());
            }
            System.out.println("ABC#" + abcNum + " collectedTraits=" + all.size());
            int shown = 0;
            for (Trait tr : all) {
                if (!(tr instanceof TraitMethodGetterSetter)) continue;
                if (shown < 5) {
                    String dbg;
                    try { dbg = abc.constants.multinameToString(tr.name_index); } catch (Exception e) { dbg = "ERR " + e; }
                    System.out.println("  traitname[" + tr.name_index + "]=" + dbg);
                    shown++;
                }
            }
            for (Trait tr : all) {
                if (!(tr instanceof TraitMethodGetterSetter)) continue;
                String nm;
                try { nm = abc.constants.multinameToString(tr.name_index); } catch (Exception e) { continue; }
                if (nm == null || !nm.contains(target)) continue;
                int mIdx = ((TraitMethodGetterSetter) tr).method_info;
                for (int b = 0; b < abc.bodies.size(); b++) {
                    MethodBody mb = abc.bodies.get(b);
                    if (mb.method_info == mIdx) {
                        System.out.println("BODYINDEX=" + b + " METHODINFO=" + mIdx + " NAME=" + nm + " abc#" + abcNum);
                    }
                }
            }
            abcNum++;
        }
        System.out.println("DONE");
    }
}

