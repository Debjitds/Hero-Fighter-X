# patch-mod1.ps1 — v10 = v9 (combo+training) + hero-select mod, 1 byte
#   Site S: abs 34124683 (Data.Global SetRuleParameters, else-branch):
#     pushtrue (26) -> pushfalse (27)  =>  not_allow_choose_enemy stays false in EVERY mode/stage
#     => all gates (confirm check MainTimeline 11012, alert 10987, icon dim 10088,
#        random-pick filters 10748/11075) become no-ops => player can select computer's heroes.
#     Costume differentiation is game-native: computer's copy auto-wears variant
#     (id+"__3", livermore__0 -> livermore__4) at avatar strip 12184 + battle spawn 14218
#     via gamesetup_hero_assigned_to — no change needed.
$ErrorActionPreference = 'Stop'
$in  = 'D:\Game\swf_work\v9.swf'
$out = 'D:\Game\swf_work\v10.swf'

$b = [System.IO.File]::ReadAllBytes($in)
"input v9.swf len: $($b.Length)"
function Hex-Win([byte[]]$b, [int]$s, [int]$e) { return (($b[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' ') }
$lat = [System.Text.Encoding]::GetEncoding(28591)

# unique context: setproperty enemy_hero (61 FE 2A), jump (10 07 00 00),
# findproperty not_allow_choose_enemy (5E C1 2A), pushtrue (26), setproperty na (61 C1 2A)
$pat = [byte[]](0x61,0xFE,0x2A, 0x10,0x07,0x00,0x00, 0x5E,0xC1,0x2A, 0x26, 0x61,0xC1,0x2A)
$hay = $lat.GetString($b); $neet = $lat.GetString($pat)
$c = 0; $from = 0; $pos = -1
while ($true) { $i = $hay.IndexOf($neet, $from); if ($i -lt 0) { break }; $c++; if ($pos -lt 0) { $pos = $i }; $from = $i + 1 }
"pattern hits: $c (first at $pos)"
if ($c -ne 1) { throw "pattern not unique" }
$pt = $pos + 10   # the pushtrue byte
"window [$($pos)..$($pos+13)]: " + (Hex-Win $b $pos ($pos+13))
if ($b[$pt] -ne 0x26) { throw ("pushtrue mismatch: {0:X2}" -f $b[$pt]) }
if ($pt -ne 34124683) { throw "unexpected offset $pt (expected 34124683)" }

$b[$pt] = 0x27   # pushfalse
[System.IO.File]::WriteAllBytes($out, $b)

# verify diff vs v9
$v9 = [System.IO.File]::ReadAllBytes($in)
$v10 = [System.IO.File]::ReadAllBytes($out)
$d = 0; $offs = @()
for ($i = 0; $i -lt $v9.Length; $i++) { if ($v9[$i] -ne $v10[$i]) { $d++; $offs += $i } }
"v10.swf written. bytes differing vs v9: $d at offsets: $($offs -join ', ')"
if ($d -ne 1 -or $offs[0] -ne $pt) { throw "unexpected diff" }
if ($v10[$pt] -ne 0x27) { throw "patch byte wrong" }
"OK: hero-select patch verified (1 byte)"
