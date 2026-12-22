# PatchUnlock.ps1 — locate LoadGameSaveData fresh-init loop push (getlocal3,getlocal5,pushbyte 0,setproperty...)
# and flip ONLY the pushbyte operand 0x00 -> 0x01 (unlock all heroes; level deferred per user).
# Verifies: unique context match, 1-byte output diff vs original.
$ErrorActionPreference = 'Stop'

$in  = 'd:\2026 Projects\Game\swf_work\HeroFighterX_FullVer.orig.swf'
$out = 'd:\2026 Projects\Game\swf_work\v6.swf'

$b = [System.IO.File]::ReadAllBytes($in)
Write-Output "file len: $($b.Length)"

$lat = [System.Text.Encoding]::GetEncoding(28591)
$hay = $lat.GetString($b)
function Find-Pattern([byte[]]$needle, [int]$max = 40) {
    $s = $lat.GetString($needle)
    $hits = @(); $from = 0
    while ($true) {
        $i = $hay.IndexOf($s, $from)
        if ($i -lt 0) { break }
        $hits += $i; $from = $i + 1
        if ($hits.Count -ge $max) { break }
    }
    return $hits
}

function Show-Ctx([byte[]]$b, [int]$off, [int]$pre, [int]$post) {
    $s = [Math]::Max(0, $off - $pre); $e = [Math]::Min($b.Length - 1, $off + $post)
    $hex = ($b[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' '
    return "@$off ctx[$s..$e]: $hex"
}

# Candidate encodings for site 2: getlocal3 (A3) getlocal5 (A6 05) pushbyte0 (24 00) setproperty (66 ..)
$pats = @{
  'site2_A3_A6_24' = [byte[]](0xA3, 0xA6, 0x05, 0x24, 0x00)
  'site1_A3_24_11' = [byte[]](0xA3, 0x24, 0x00, 0x11, 0xE8, 0x03)
}
foreach ($k in $pats.Keys | Sort-Object) {
    $h = Find-Pattern $pats[$k]
    Write-Output ("{0}: {1} hit(s)" -f $k, @($h).Count)
    foreach ($o in @($h)) { Write-Output ("   " + (Show-Ctx $b $o 6 10)) }
}
