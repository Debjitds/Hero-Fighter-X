# make-combo.ps1 — v8 = pristine SWF + ALL 3 byte flips (hero unlock + card mod)
#   unlock: abs 34158228 pushbyte operand 0x00 -> 0x01  (LoadGameSaveData fresh-init: every hero starts exp=1 => unlocked)  [proven in HeroFighterX-unlock.apk]
#   card1:  abs 34161237 pushfalse 0x27 -> pushtrue 0x26 (LoadCardNum: temphack = true always)
#   card2:  abs 34161340 pushbyte operand 0x00 -> 0x7F   (LoadCardNum wipe loop fills all 20 cards to 127)
$ErrorActionPreference = 'Stop'
$in  = 'D:\Game\swf_work\HeroFighterX_FullVer.orig.swf'
$out = 'D:\Game\swf_work\v8.swf'

$b = [System.IO.File]::ReadAllBytes($in)
"file len: $($b.Length)"

function Hex-Win([byte[]]$b, [int]$s, [int]$e) { return (($b[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' ') }

# --- site U (unlock): D3 62 05 24 00 61 EB (getlocal3, getlocal5, pushbyte 0, setproperty)
$u = 34158228
"U window [$($u-4)..$($u+2)]: " + (Hex-Win $b ($u-4) ($u+2))
if ($b[$u-4] -ne 0xD3) { throw "U -4 not getlocal3" }
if ($b[$u-3] -ne 0x62 -or $b[$u-2] -ne 0x05) { throw "U getlocal mismatch" }
if ($b[$u-1] -ne 0x24) { throw ("U not pushbyte: {0:X2}" -f $b[$u-1]) }
if ($b[$u] -ne 0x00) { throw ("U operand not 00: {0:X2}" -f $b[$u]) }
if ($b[$u+1] -ne 0x61 -or $b[$u+2] -ne 0xEB) { throw "U setproperty mismatch" }

# --- site C1 (card temphack): 5E 80 2A 27 61 80 2A + following 5E F2 2E 24 00 61 F2 2E
$c1 = 34161237
"C1 window [$($c1-3)..$($c1+10)]: " + (Hex-Win $b ($c1-3) ($c1+10))
if ($b[$c1-3] -ne 0x5E -or $b[$c1-2] -ne 0x80 -or $b[$c1-1] -ne 0x2A) { throw "C1 findproperty mismatch" }
if ($b[$c1] -ne 0x27) { throw ("C1 not pushfalse: {0:X2}" -f $b[$c1]) }
if ($b[$c1+1] -ne 0x61 -or $b[$c1+2] -ne 0x80 -or $b[$c1+3] -ne 0x2A) { throw "C1 setproperty mismatch" }

# --- site C2 (card wipe value): pushbyte opcode at 34161339, operand at 34161340
# context: 60 F0 2A | 60 F2 2E | 24 00 | 61 EB 3C
$c2 = 34161340
"C2 window [$($c2-8)..$($c2+3)]: " + (Hex-Win $b ($c2-8) ($c2+3))
if ($b[$c2-1] -ne 0x24) { throw ("C2 not pushbyte: {0:X2}" -f $b[$c2-1]) }
if ($b[$c2] -ne 0x00) { throw ("C2 operand not 00: {0:X2}" -f $b[$c2]) }
if ($b[$c2+1] -ne 0x61 -or $b[$c2+2] -ne 0xEB -or $b[$c2+3] -ne 0x3C) { throw "C2 setproperty mismatch" }

# --- uniqueness of all three full context patterns
$lat = [System.Text.Encoding]::GetEncoding(28591)
$hay = $lat.GetString($b)
function Count-Pattern([byte[]]$pat) {
    $s = $lat.GetString($pat); $c = 0; $from = 0
    while ($true) { $i = $hay.IndexOf($s, $from); if ($i -lt 0) { break }; $c++; $from = $i + 1 }
    return $c
}
$pU  = [byte[]](0xD3,0x62,0x05,0x24,0x00,0x61,0xEB)
$pC1 = [byte[]](0x5E,0x80,0x2A,0x27,0x61,0x80,0x2A,0x5E,0xF2,0x2E,0x24,0x00,0x61,0xF2,0x2E)
$pC2 = [byte[]](0x60,0xF0,0x2A,0x60,0xF2,0x2E,0x24,0x00,0x61,0xEB,0x3C)
$nu = Count-Pattern $pU; $n1 = Count-Pattern $pC1; $n2 = Count-Pattern $pC2
"pattern U hits: $nu   C1 hits: $n1   C2 hits: $n2"
if ($nu -ne 1) { throw "pattern U not unique" }
if ($n1 -ne 1) { throw "pattern C1 not unique" }
if ($n2 -ne 1) { throw "pattern C2 not unique" }
# patterns must not overlap each other's sites
if ([Math]::Abs($u - $c1) -lt 16 -or [Math]::Abs($u - $c2) -lt 16 -or [Math]::Abs($c1 - $c2) -lt 16) { throw "sites too close" }

# --- PATCH: three bytes
$b[$u]  = 0x01   # unlock: pushbyte 1
$b[$c1] = 0x26   # pushtrue
$b[$c2] = 0x7F   # pushbyte 127
[System.IO.File]::WriteAllBytes($out, $b)

# --- verify: exactly 3 bytes differ, at the right offsets
$c = [System.IO.File]::ReadAllBytes($out)
$a0 = [System.IO.File]::ReadAllBytes($in)
$d = 0; $offs = @()
for ($i = 0; $i -lt $a0.Length; $i++) { if ($a0[$i] -ne $c[$i]) { $d++; $offs += $i } }
"v8.swf written. bytes differing vs pristine: $d at offsets: $($offs -join ', ')"
if ($d -ne 3 -or $offs[0] -ne $u -or $offs[1] -ne $c1 -or $offs[2] -ne $c2) { throw "unexpected diff!" }
"OK: 3-byte combined patch verified"
