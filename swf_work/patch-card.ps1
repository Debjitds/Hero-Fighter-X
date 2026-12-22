# patch-card.ps1 — v7 card mod (all cards owned + effectively unlimited)
# Two 1-byte flips inside Data.Global.LoadCardNum (body 290, codeStart=34161191, code len 204):
#   site1 abs 34161237 (rel 46): pushfalse(0x27) -> pushtrue(0x26)   [temphack = false -> true]
#   site2 abs 34161340 (rel 149): pushbyte operand 0x00 -> 0x7F (127) [wipe loop fills all cards to 127]
# Result: every LoadCardNum call (card screen open, match start w/ card, GetACard) sets
# all 20 cards_num entries to 127 and saves to SharedObject. Cards never run out.
$ErrorActionPreference = 'Stop'

$in  = 'D:\Game\swf_work\HeroFighterX_FullVer.orig.swf'
$out = 'D:\Game\swf_work\v7.swf'

$b = [System.IO.File]::ReadAllBytes($in)
Write-Output "file len: $($b.Length)"

$codeStart = 34161191
$site1 = $codeStart + 46    # pushfalse
$site2 = $codeStart + 148   # pushbyte opcode
$site2op = $site2 + 1       # pushbyte operand

function Hex-Win([byte[]]$b, [int]$s, [int]$e) {
    return (($b[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' ')
}

# --- context verification site1: findproperty(5E) mn5376(80 2A) pushfalse(27) setproperty(61) mn5376(80 2A)
$w1 = Hex-Win $b ($site1 - 3) ($site1 + 3)
Write-Output "site1 window [$($site1-3)..$($site1+3)]: $w1"
if ($b[$site1 - 3] -ne 0x5E) { throw "site1 -3 not findproperty(5E)" }
if ($b[$site1 - 2] -ne 0x80 -or $b[$site1 - 1] -ne 0x2A) { throw "site1 multiname mismatch" }
if ($b[$site1] -ne 0x27) { throw ("site1 not pushfalse: {0:X2}" -f $b[$site1]) }
if ($b[$site1 + 1] -ne 0x61 -or $b[$site1 + 2] -ne 0x80 -or $b[$site1 + 3] -ne 0x2A) { throw "site1 setproperty mismatch" }

# --- context verification site2: getlex 5488(60 F0 2A) getlex tempi(60 F2 2E) pushbyte(24) 00 setproperty(61) mn7787(EB 3C)
$w2 = Hex-Win $b ($site2 - 6) ($site2 + 3)
Write-Output "site2 window [$($site2-6)..$($site2+3)]: $w2"
if ($b[$site2 - 6] -ne 0x60 -or $b[$site2 - 5] -ne 0xF0 -or $b[$site2 - 4] -ne 0x2A) { throw "site2 getlex cards_num mismatch" }
if ($b[$site2 - 3] -ne 0x60 -or $b[$site2 - 2] -ne 0xF2 -or $b[$site2 - 1] -ne 0x2E) { throw "site2 getlex tempi mismatch" }
if ($b[$site2] -ne 0x24) { throw ("site2 not pushbyte: {0:X2}" -f $b[$site2]) }
if ($b[$site2op] -ne 0x00) { throw ("site2 operand not 0: {0:X2}" -f $b[$site2op]) }
if ($b[$site2op + 1] -ne 0x61 -or $b[$site2op + 2] -ne 0xEB -or $b[$site2op + 3] -ne 0x3C) { throw "site2 setproperty mismatch" }

# --- uniqueness of both full context patterns in the whole 35MB file
$lat = [System.Text.Encoding]::GetEncoding(28591)
$hay = $lat.GetString($b)
function Count-Pattern([byte[]]$pat) {
    $s = $lat.GetString($pat); $c = 0; $from = 0
    while ($true) { $i = $hay.IndexOf($s, $from); if ($i -lt 0) { break }; $c++; $from = $i + 1 }
    return $c
}
# site1 pattern extended with following "tempi = 0" bytes (5E F2 2E 24 00 61 F2 2E)
# to disambiguate from the identical "temphack = false" in LoadGameSaveData + 1 other body.
# Also verify our hit is the one inside body 290 (@34161234).
$p1 = [byte[]](0x5E,0x80,0x2A,0x27,0x61,0x80,0x2A,0x5E,0xF2,0x2E,0x24,0x00,0x61,0xF2,0x2E)
$p2 = [byte[]](0x60,0xF0,0x2A,0x60,0xF2,0x2E,0x24,0x00,0x61,0xEB,0x3C)
$c1 = Count-Pattern $p1
$c2 = Count-Pattern $p2
Write-Output "pattern1 hits: $c1  pattern2 hits: $c2"
if ($c1 -ne 1) { throw "pattern1 not unique" }
if ($c2 -ne 1) { throw "pattern2 not unique" }
# confirm the unique pattern1 match lands exactly at our body-290 site
$lat2 = [System.Text.Encoding]::GetEncoding(28591)
$i1 = $lat2.GetString($b).IndexOf($lat2.GetString($p1))
if (($i1 + 3) -ne $site1) { throw ("pattern1 match at $i1, expected pushfalse at $site1") }

# --- PATCH: two bytes
$b[$site1]    = 0x26   # pushtrue
$b[$site2op]  = 0x7F   # pushbyte 127
[System.IO.File]::WriteAllBytes($out, $b)

# --- verify: exactly 2 bytes differ
$c = [System.IO.File]::ReadAllBytes($out)
$a0 = [System.IO.File]::ReadAllBytes($in)
$d = 0; $offs = @()
for ($i = 0; $i -lt $a0.Length; $i++) { if ($a0[$i] -ne $c[$i]) { $d++; $offs += $i } }
Write-Output "v7.swf written. bytes differing vs original: $d at offsets: $($offs -join ', ')"
if ($d -ne 2 -or ($offs[0] -ne $site1) -or ($offs[1] -ne $site2op)) { throw "unexpected diff!" }
Write-Output "OK: 2-byte patch verified"
