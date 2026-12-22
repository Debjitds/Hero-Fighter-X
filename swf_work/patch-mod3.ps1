# patch-mod3.ps1 — v11 = v10 (combo+training+hero-select) + PLAYER-ONLY unlimited stamina, 7 bytes
#   Site: abs 34475301, inside Game.ObjH Run() per-frame block (pcode lines 38857-38868, body 1551):
#     if(con >= 0) {                       <- runs EVERY frame, ONLY for human-controlled characters
#        this.gox = ix;
#        this.goz = iz;                    <- 7 bytes: D0 60 93 03 68 A5 0F  (getlocal0; getlex iz; initproperty goz)
#        this.gor = bt_region;
#     }
#   Swapped to: D0 60 C6 01 68 E7 03 = getlocal0; getlex mSt; initproperty st  => this.st = this.mSt
#   => player stamina refilled to max every frame: run never stops (st==0 never), jump/dash/roll
#      gates (st < cost*st_rate) always pass. goz (AI-only + vsMode respawn coordinate, player's
#      own code never reads it) stays at its spawn value - no side effects. AI untouched (their
#      identical gox/goz/gor block in the AI function has no con>=0 guard and is not patched).
#   Backup: v10-backup.swf (SHA256 C22030A4AC18AD0299465FB2A76DF702FEB8A778568C2DCCCF10A61FE7EDA9D7)
$ErrorActionPreference = 'Stop'
$in  = 'D:\Game\swf_work\v10.swf'
$out = 'D:\Game\swf_work\v11.swf'

$b = [System.IO.File]::ReadAllBytes($in)
"input v10.swf len: $($b.Length)"
function Hex-Win([byte[]]$b, [int]$s, [int]$e) { return (($b[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' ') }
$lat = [System.Text.Encoding]::GetEncoding(28591)

# unique context: ifnge +21 | gox-write triple | goz-write triple
#   (the identical gox/iz/goz block in the AI function has NO ifnge 0F 15 00 00 in front)
$pat = [byte[]](0x0F,0x15,0x00,0x00, 0xD0,0x60,0x91,0x03,0x68,0xA4,0x0F, 0xD0,0x60,0x93,0x03,0x68,0xA5,0x0F)
$hay = $lat.GetString($b); $neet = $lat.GetString($pat)
$c = 0; $from = 0; $pos = -1
while ($true) { $i = $hay.IndexOf($neet, $from); if ($i -lt 0) { break }; $c++; if ($pos -lt 0) { $pos = $i }; $from = $i + 1 }
"pattern hits: $c (first at $pos)"
if ($c -ne 1) { throw "pattern not unique" }
$gz = $pos + 11   # start of the goz-write triple
"window [$($pos)..$($pos+17)]: " + (Hex-Win $b $pos ($pos+17))
if ($gz -ne 34475301) { throw "unexpected offset $gz (expected 34475301)" }

# replace goz-write with st-write (same 7 bytes)
$new = [byte[]](0xD0,0x60,0xC6,0x01,0x68,0xE7,0x03)
for ($k = 0; $k -lt 7; $k++) { $b[$gz + $k] = $new[$k] }
[System.IO.File]::WriteAllBytes($out, $b)

# verify diff vs v10 (same-length swap: only bytes that actually differ count = 4)
$v10 = [System.IO.File]::ReadAllBytes($in)
$v11 = [System.IO.File]::ReadAllBytes($out)
$d = 0; $offs = @()
for ($i = 0; $i -lt $v10.Length; $i++) { if ($v10[$i] -ne $v11[$i]) { $d++; $offs += $i } }
"v11.swf written. bytes differing vs v10: $d at offsets $($offs[0])..$($offs[-1])"
if ($d -ne 4) { throw "unexpected diff count" }
foreach ($o in @(($gz+2), ($gz+3), ($gz+5), ($gz+6))) { if ($offs -notcontains $o) { throw "unexpected diff offset $o" } }
"old bytes were: " + (Hex-Win $v10 $gz ($gz+6))
"new bytes are : " + (Hex-Win $v11 $gz ($gz+6))
if (($v11[$gz..($gz+6)] -join ',') -ne ($new -join ',')) { throw "patch bytes wrong" }
"OK: player-only unlimited stamina patch verified (7 bytes, same length swap)"
