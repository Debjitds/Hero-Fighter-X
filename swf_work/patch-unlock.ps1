# PatchUnlock.ps1 v2 — single-byte unlock patch, fully verified.
# Flip body280@706 pushbyte operand 0x00 -> 0x01 (unlocks heroes 2..N at fresh start).
# Also flips DoABC tag length +1? NO: size unchanged. Only ONE byte in the whole file changes.
$ErrorActionPreference = 'Stop'

$in  = 'd:\2026 Projects\Game\swf_work\HeroFighterX_FullVer.orig.swf'
$out = 'd:\2026 Projects\Game\swf_work\v6.swf'

$b = [System.IO.File]::ReadAllBytes($in)
Write-Output "file len: $($b.Length)"

# context checks (absolute = codeStart + rel)
$codeStart = 34157513 + 8                 # after body header (98 02 08 0B 03 04 97 19)
$site2 = $codeStart + 706
$win = ($b[($site2-8)..($site2+8)] | ForEach-Object { $_.ToString('X2') }) -join ' '
Write-Output "window around abs $site2 (rel706): $win"
if ($b[$site2 - 3] -ne 0xD3) { throw "ctx mismatch -3" }                                        # getlocal3 (new table)
if ($b[$site2 - 2] -ne 0x62) { throw "ctx mismatch -2" }                                        # getlocal
if ($b[$site2 - 1] -ne 0x05) { throw "ctx mismatch -1" }                                        # reg 5
if ($b[$site2]     -ne 0x24) { throw ("opcode byte not 24: {0:X2}" -f $b[$site2]) }              # pushbyte
if ($b[$site2 + 1] -ne 0x00) { throw "operand not zero" }
if ($b[$site2 + 2] -ne 0x61) { throw "next not setproperty" }                                    # setproperty
Write-Output ("context verified: getlocal3/getlocal 5/24 00/61 at abs {0}" -f $site2)

# confirm uniqueness of this exact 7-byte context in whole file
$lat = [System.Text.Encoding]::GetEncoding(28591)
$hay = $lat.GetString($b)
$pat = $lat.GetString([byte[]](0xD3, 0x62, 0x05, 0x24, 0x00, 0x61))
$count = 0; $from = 0
while ($true) { $i = $hay.IndexOf($pat, $from); if ($i -lt 0) { break }; $count++; $from = $i + 1 }
if ($count -ne 1) { throw "context not unique: $count" }
Write-Output "context unique (1 hit)"

# also sanity: DoABC header right before code: codeStart-8
$hdr = ($b[($codeStart-8)..($codeStart-1)] | ForEach-Object { $_.ToString('X2') }) -join ' '
Write-Output "body header before code: $hdr"
if ($hdr -ne '98 02 08 0B 03 04 97 19') { throw "body header mismatch" }

# PATCH: one byte
$b[$site2 + 1] = 0x01
[System.IO.File]::WriteAllBytes($out, $b)

# verify exactly 1 byte differs
$c = [System.IO.File]::ReadAllBytes($out)
$a0 = [System.IO.File]::ReadAllBytes($in)
$d = 0; $where = -1
for ($i = 0; $i -lt $a0.Length; $i++) { if ($a0[$i] -ne $c[$i]) { $d++; if ($where -lt 0) { $where = $i } } }
Write-Output "v6.swf written. bytes differing vs original: $d at first offset $where (len $($c.Length))"
