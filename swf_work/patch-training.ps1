# patch-training.ps1 — v9 = v8 (combo) + training mod, 2 site edits, all size-preserving
#   Site T (unlock): abs 34084970 (cinit body 178, codeStart 34081105, addr 3865):
#     getlex s_mission (60 84 2B) -> pushbyte -1, nop (24 FF 02)
#     makes act0 training entry [2]=-1 like acts 1-6 => game's own auto-unlock (map load,
#     runs for every act <= act_reached) sets stages[act][7]=1 even on EXISTING saves.
#   Site C (cooldown): abs 34720673 (MainTimeline, pushshort 14400 @34720670, add @+3):
#     add (A0) -> subtract (A3) => training_date.seconds -= 14400 => date lands in the PAST
#     => every cooldown check (<=0 available / >0 active) reads "no cooldown" forever.
$ErrorActionPreference = 'Stop'
$in  = 'D:\Game\swf_work\v8.swf'
$out = 'D:\Game\swf_work\v9.swf'

$b = [System.IO.File]::ReadAllBytes($in)
"input v8.swf len: $($b.Length)"
function Hex-Win([byte[]]$b, [int]$s, [int]$e) { return (($b[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' ') }
$lat = [System.Text.Encoding]::GetEncoding(28591)

# ---- Site T: full context pattern (act0 training entry) ----
$tPat = [byte[]](0x24,0x01,0x2A,0x60,0x84,0x2B,0x24,0x03,0x60,0x8A,0x2B,
                 0x2C,0xAB,0x40, 0x2C,0xA1,0x40, 0x2C,0x9C,0x40, 0x2C,0x9B,0x40, 0x2C,0xAC,0x40,
                 0x56,0x05, 0x56,0x00, 0x2C,0x99,0x3F, 0x56,0x01, 0x56,0x08)
$hay = $lat.GetString($b); $neet = $lat.GetString($tPat)
$c = 0; $from = 0; $tPos = -1
while ($true) { $i = $hay.IndexOf($neet, $from); if ($i -lt 0) { break }; $c++; if ($tPos -lt 0) { $tPos = $i }; $from = $i + 1 }
"pattern T hits: $c (first at $tPos)"
if ($c -ne 1) { throw "pattern T not unique" }
$tStart = $tPos + 3   # the getlex s_mission bytes (60 84 2B)
"T window [$($tStart-3)..$($tStart+8)]: " + (Hex-Win $b ($tStart-3) ($tStart+8))
if ($b[$tStart] -ne 0x60 -or $b[$tStart+1] -ne 0x84 -or $b[$tStart+2] -ne 0x2B) { throw "site T bytes mismatch" }
if ($tStart -ne 34084970) { throw ("site T at unexpected offset $tStart (expected 34084970)") }

# ---- Site C: pushshort 14400 + add ----
$cPat = [byte[]](0x25,0xC0,0x70,0xA0)
$neec = $lat.GetString($cPat)
$c2 = 0; $from = 0; $cPos = -1
while ($true) { $i = $hay.IndexOf($neec, $from); if ($i -lt 0) { break }; $c2++; if ($cPos -lt 0) { $cPos = $i }; $from = $i + 1 }
"pattern C hits: $c2 (first at $cPos)"
if ($c2 -ne 1) { throw "pattern C not unique" }
$addOff = $cPos + 3
"C window [$($addOff-3)..$($addOff+3)]: " + (Hex-Win $b ($addOff-3) ($addOff+3))
if ($b[$addOff] -ne 0xA0) { throw ("site C not add: {0:X2}" -f $b[$addOff]) }

# ---- PATCH ----
$b[$tStart]   = 0x24   # pushbyte
$b[$tStart+1] = 0xFF   # -1
$b[$tStart+2] = 0x02   # nop (padding, was multiname byte)
$b[$addOff]   = 0xA3   # subtract
[System.IO.File]::WriteAllBytes($out, $b)

# ---- verify diff vs v8 ----
$v8 = [System.IO.File]::ReadAllBytes($in)
$v9 = [System.IO.File]::ReadAllBytes($out)
$d = 0; $offs = @()
for ($i = 0; $i -lt $v8.Length; $i++) { if ($v8[$i] -ne $v9[$i]) { $d++; $offs += $i } }
"v9.swf written. bytes differing vs v8: $d at offsets: $($offs -join ', ')"
if ($d -ne 4) { throw "unexpected diff count: $d" }
if ($offs[0] -ne $tStart -or $offs[1] -ne ($tStart+1) -or $offs[2] -ne ($tStart+2) -or $offs[3] -ne $addOff) { throw "unexpected diff offsets" }
"OK: training patch verified (4 bytes)"
