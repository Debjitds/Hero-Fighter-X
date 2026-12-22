# patch-mod2.ps1 — v12 = v11 (combo+training+hero-select+player-stamina) + PLAYER-ONLY unlimited MP, overriding all MP rules
#   Patch A (player-only, per-frame): abs 34475294, 7 bytes, same-length swap inside the
#     if(con >= 0) block of Game.ObjH Run() (same block as the v11 stamina swap):
#       old: D0 60 91 03 68 A4 0F  = getlocal0; getlex ix;      initproperty gox   (this.gox = ix)
#       new: D0 60 C5 01 68 BD 02  = getlocal0; getlex mMp;     initproperty mp    (this.mp  = mMp)
#     => player MP refilled to max EVERY frame: full bar always; specials gate
#        (AS3 9200: atgr.mp > mp) always passes; ALL mp regen/drain rules become moot for the
#        player (player_mp_stop, mp_stop_and_gain_by_attack, mp_stop_if_no_hit_for_7s,
#        mp_lose_if_no_hit_for_7s, mpBurn, no-regen stages, card rules...).
#        gox is read only by AI funcs + vsMode respawn under goAI==Stay/GoThere (never the
#        player) - same safety profile as the v11 goz swap.
#   Patch B (rule override): abs 34423259, 6 bytes, same-length swap in StoryObjReborn (body 1424):
#       old: 60 9E 03 66 BD 02    = getlex storyO; getproperty mp            (value: storyO.mp)
#       new: 25 B0 EA 01 02 02    = pushshort 30000; nop; nop
#     NOTE: 30000 chosen (not 99999) because FFDec decodes pushshort operands sign-extended from
#     16 bits (99999 would read back as -31073 in ffdec's view); 30000 < 32768 is positive under
#     every decoding and is 10x above the largest possible special cost (specials can never cost
#     more than mMp, which tops out in the low thousands).
#     => AS3 3035 `if(storyO.mp > 0) this.mMp2 = storyO.mp;` becomes mMp2 = 99999 always.
#        mMp2 (default 99999, Obj.as L290) is the per-stage special-budget cap in the special
#        gate (AS3 9200 / AI gates 12172, 12191: atgr.mp > mMp2 blocks specials no matter the
#        current MP) - with 99999 the cap can never block. (This one is global: it removes a
#        stage rule, like the hero-select flag flip.)
#   Base: v11.swf. Backups on file: v10-backup.swf (pre-stamina), v10.swf, v8/v9 chain.
$ErrorActionPreference = 'Stop'
$in  = 'D:\Game\swf_work\v11.swf'
$out = 'D:\Game\swf_work\v12.swf'

$b = [System.IO.File]::ReadAllBytes($in)
"input v11.swf len: $($b.Length)"
function Hex-Win([byte[]]$b, [int]$s, [int]$e) { return (($b[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' ') }
$lat = [System.Text.Encoding]::GetEncoding(28591)
$hay = $lat.GetString($b)

function Find-Uniq([byte[]]$pat) {
  $neet = $lat.GetString($pat)
  $c = 0; $from = 0; $script:pos = -1
  while ($true) { $i = $hay.IndexOf($neet, $from); if ($i -lt 0) { break }; $c++; if ($script:pos -lt 0) { $script:pos = $i }; $from = $i + 1 }
  if ($c -ne 1) { throw ("pattern not unique: hits=$c") }
  return $script:pos
}

# ---- Patch A: gox -> mp in the con>=0 per-frame block ----
# unique context: ifnge +21 | gox-write | (v11) st-write
$patA = [byte[]](0x0F,0x15,0x00,0x00, 0xD0,0x60,0x91,0x03,0x68,0xA4,0x0F, 0xD0,0x60,0xC6,0x01,0x68,0xE7,0x03)
$posA = Find-Uniq $patA
$gxA = $posA + 4
"patchA context hits: 1 (first at $posA); gox triple at $gxA"
if ($gxA -ne 34475294) { throw "unexpected offset $gxA (expected 34475294)" }
"before A: " + (Hex-Win $b $gxA ($gxA+6))
$newA = [byte[]](0xD0,0x60,0xC5,0x01,0x68,0xBD,0x02)
for ($k = 0; $k -lt 7; $k++) { $b[$gxA + $k] = $newA[$k] }
"after  A: " + (Hex-Win $b $gxA ($gxA+6))

# ---- Patch B: mMp2 = storyO.mp -> 99999 ----
$patB = [byte[]](0xD0,0x60,0x9E,0x03,0x66,0xBD,0x02,0x61,0xE9,0x03)
$posB = Find-Uniq $patB
$valB = $posB + 1
"patchB context hits: 1 (first at $posB); value read at $valB"
if ($valB -ne 34423259) { throw "unexpected offset $valB (expected 34423259)" }
"before B: " + (Hex-Win $b $posB ($posB+9))
$newB = [byte[]](0x25,0xB0,0xEA,0x01,0x02,0x02)
for ($k = 0; $k -lt 6; $k++) { $b[$valB + $k] = $newB[$k] }
"after  B: " + (Hex-Win $b $posB ($posB+9))

[System.IO.File]::WriteAllBytes($out, $b)

# ---- verify diff vs v11 ----
$v11 = [System.IO.File]::ReadAllBytes($in)
$v12 = [System.IO.File]::ReadAllBytes($out)
$d = 0; $offs = @()
for ($i = 0; $i -lt $v11.Length; $i++) { if ($v11[$i] -ne $v12[$i]) { $d++; $offs += $i } }
"v12.swf written. bytes differing vs v11: $d"
"offsets: $($offs -join ', ')"
# expected: A -> 4 bytes (91->C5 @+2? no: bytes 2,3,5,6 of triple => 34475296,297,299,300)
#           B -> 5 bytes (34423259,60? no: value bytes 0..4 differ, last 02==02)
$expect = @(34475296, 34475297, 34475299, 34475300, 34423259, 34423260, 34423261, 34423262, 34423263)
if ($d -ne $expect.Count) { throw "unexpected diff count $d (expected $($expect.Count))" }
foreach ($o in $expect) { if ($offs -notcontains $o) { throw "unexpected diff offset $o" } }
"OK: player-only unlimited MP patch verified (2 same-length swaps, $d differing bytes)"
