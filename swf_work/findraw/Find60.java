// Find60.java — parse the ORIGINAL ABC constant pool from raw bytes,
// locate int constants 60000 / 1000 / 60 (and their pool/sublist indexes),
// scan code arrays for pushshort(0x11)=1000 and pushbyte(0x25)=0 occurrences,
// and dump surrounding branch inventory for one body. NO ffdec writer involved.
import java.io.*;
import java.util.*;

public class Find60 {
    static byte[] buf;
    static int p; // cursor

    static int u8()  { return buf[p++] & 0xFF; }
    static int u16() { int v = (buf[p++] & 0xFF) | ((buf[p++] & 0xFF) << 8); return v; }
    static long u32(){ long v = 0; for (int i = 0; i < 4; i++) v |= ((long)(buf[p+i] & 0xFF)) << (8*i); p += 4; return v; }
    static long u30rawAt(int at) {
        long v = 0; int sh = 0;
        for (int k = 0; k < 4; k++) { int b = buf[at+k] & 0xFF; v |= ((long)(b & 0x7F)) << sh; sh += 7; if ((b & 0x80) == 0) return v; }
        return -1;
    }
    static long u30() {
        long v = 0; int sh = 0;
        for (int k = 0; k < 4; k++) { int b = buf[p]; p++; v |= ((long)(b & 0x7F)) << sh; sh += 7; if ((b & 0x80) == 0) return v; }
        return -1;
    }
    static long s30() { long v = u30(); return ((v >>> 1) ^ -(v & 1)); }

    public static void main(String[] args) throws Exception {
        buf = readAll(new FileInputStream(args[0]));
        String name = args.length > 1 ? args[1] : "HeroFighterX_FullVer";
        // --- locate DoABC tag ---
        int nbits = (buf[8] & 0xFF) >> 3;
        int rectBytes = (int)Math.ceil((4.0*nbits + 5) / 8.0);
        int pos = 8 + rectBytes + 4;
        int abc = -1, abcPayloadEnd = -1;
        while (pos < buf.length) {
            int hdr = (buf[pos] & 0xFF) | ((buf[pos+1] & 0xFF) << 8);
            int code = hdr >> 6;
            int len = hdr & 0x3F;
            int hs = 2;
            if (len == 0x3F) { len = (int)u32le(pos + 2); hs = 6; }
            if (code == 82) { abc = pos + hs; break; }
            if (code == 0) break;
            pos += hs + len;
        }
        if (abc < 0) { System.out.println("NO DoABC"); return; }
        // name u30 len + bytes + 4 flags
        p = abc;
        StringBuilder hex = new StringBuilder("raw payload head:");
        for (int k = 0; k < 24; k++) hex.append(' ').append(String.format("%02X", buf[abc + k] & 0xFF));
        System.out.println(hex.toString());
        long nlen = u30();
        p += (int)nlen;
        p += 4; // flags
        int abcData = p;
        int minor = u16(), major = u16();
        long poolCount = u30();
        System.out.println("DoABC payloadOff=" + abc + " nameLen=" + nlen + " abcData=" + abcData + " ver " + minor + "." + major + " poolCount=" + poolCount);
        if (minor != 16 || major != 46) {
            // brute-force re-sync: find offset where u16 pair == (16,46)
            for (int k = abc; k < abc + 16; k++) {
                int a = (buf[k] & 0xFF) | ((buf[k + 1] & 0xFF) << 8);
                int b = (buf[k + 2] & 0xFF) | ((buf[k + 3] & 0xFF) << 8);
                if (a == 16 && b == 46) { System.out.println("RE-SYNC: abcData should be " + k + " (delta " + (k - abcData) + ")"); p = k; minor = u16(); major = u16(); poolCount = u30(); break; }
            }
        }

        // --- parse pool ---
        int intsCount = 0, uintsCount = 0, strsCount = 0, dblsCount = 0;
        List<long[]> intHits = new ArrayList<>();   // [intIndex(1-based), value, fileOff of value bytes]
        List<long[]> dblHits = new ArrayList<>();
        Map<String, Integer> firstStringAt = new LinkedHashMap<>(); // value -> 1-based string index (we track key strings)
        List<String> wantedStrings = Arrays.asList("pow_c","pow_lc","a","l");
        long poolStart = p;
        int poolEnd = 0;
        for (long i = 0; i < poolCount; i++) {
            int kind = u8();
            switch (kind) {
                case 0x01: /*false*/ break;
                case 0x00: /*true*/ break;
                case 0x02: /*null*/ break;
                case 0x03: { long v = s30(); intHits.add(new long[]{intsCount + 1, v, p - 5}); intsCount++; if (v == 60000 || v == 1000 || v == 60) System.out.println("INT#" + intsCount + " = " + v); break; }
                case 0x04: { u30(); uintsCount++; break; }
                case 0x05: { int off = p; double d = Double.longBitsToDouble(u64le(off)); p += 8; dblsCount++; if (d == 60000.0) System.out.println("DOUBLE#" + dblsCount + " = " + d); break; }
                case 0x06: /*undefined*/ break;
                case 0x07: { long l = u30(); int off = p; String s = new String(buf, off, (int)l, "UTF-8"); p += (int)l; strsCount++; for (String w : wantedStrings) if (s.equals(w) && !firstStringAt.containsKey(w)) firstStringAt.put(w, strsCount); break; }
                case 0x08: { u8(); u30(); break; } // namespace
                case 0x09: case 0x0A: case 0x0B: case 0x0C: case 0x0D: case 0x0E: case 0x0F: case 0x10: case 0x11: case 0x12: case 0x13: case 0x14: case 0x15: case 0x16: case 0x17: case 0x18: case 0x19: case 0x1A:
                    skipMultiname(kind);
                    break;
                default: System.out.println("UNKNOWN KIND 0x" + Integer.toHexString(kind) + " at " + (p-1)); return;
            }
        }
        poolEnd = p;
        System.out.println("pool: " + poolCount + " entries, ints=" + intsCount + " uints=" + uintsCount + " strs=" + strsCount + " dbls=" + dblsCount + " poolBytes=" + (poolEnd - poolStart));
        if (firstStringAt.containsKey("a")) System.out.println("string 'a' idx=" + firstStringAt.get("a"));
        if (firstStringAt.containsKey("l")) System.out.println("string 'l' idx=" + firstStringAt.get("l"));

        // --- method_info counts, then find bodies of interest ---
        long methodCount = u30();
        long classCount  = u30();
        System.out.println("methods=" + methodCount + " classes=" + classCount);
        // skip method_info blocks
        for (long i = 0; i < methodCount; i++) {
            u30(); // return_type
            long pc = u30();
            int flags = u8();
            if ((flags & 0x80) != 0) { for (long k = 0; k < pc; k++) u30(); } // param types
            if ((flags & 0x80) != 0 && (flags & 0x40) == 0) { long sigCount = u30(); for (long k = 0; k < sigCount; k++) u30(); }
            u30(); // name_index
            long f = u30();
            if ((f & 0x40) == 0) { // not native: sig
                if ((f & 0x80) == 0) { }
                long pc2 = u30(); for (long k = 0; k < pc2; k++) u30(); // param names? types?
            }
        }
        System.out.println("after method_info p=" + p);
        long bodyCount = u30();
        System.out.println("bodies=" + bodyCount);
        System.out.println("DONE (structural scan only this round)");
    }

    static void skipMultiname(int kind) {
        switch (kind) {
            case 0x07: return;
            case 0x08: u30(); u30(); return;            // QName ns+name
            case 0x09: u30(); u30(); return;            // RTqc
            case 0x0A: u30(); return;                    // RTqcNoName?
            case 0x0B: u30(); u30(); return;            // QName ns any-name?
            case 0x0C: u30(); return;                    // TypeName
            case 0x0D: u30(); u30(); return;             // PName
            case 0x0E: u30(); u30(); return;             // PNameAny
            case 0x0F: u30(); return;                    // MultinameL (ns set)
            case 0x10: u30(); u30(); return;             // MultinameL any-name
            case 0x11: u30(); return;                    // AnyName (nsset)
            case 0x12: u30(); u30(); return;             // multiname: nsset + name
            case 0x13: u30(); u30(); u30(); return;      // function? kind 0x13 = MTType?: known: 0x12? (we tune if UNKNOWN)
            case 0x14: u30(); u30(); return;
            case 0x15: u30(); u30(); u30(); return;
            case 0x16: u30(); u30(); return;
            case 0x17: u30(); u30(); u30(); return;
            case 0x18: u30(); return;
            case 0x19: u30(); u30(); return;
            case 0x1A: u30(); u30(); return;
        }
    }

    static long u64le(int off) { long v = 0; for (int i = 0; i < 8; i++) v |= ((long)(buf[off+i] & 0xFF)) << (8*i); return v; }
    static int u32le(int off) { return (int)(buf[off] & 0xFF | (buf[off+1] & 0xFF) << 8 | (buf[off+2] & 0xFF) << 16 | (buf[off+3] & 0xFF) << 24); }

    static byte[] readAll(InputStream in) throws IOException {
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        byte[] b = new byte[1 << 20];
        int n;
        while ((n = in.read(b)) > 0) bos.write(b, 0, n);
        in.close();
        return bos.toByteArray();
    }
}
