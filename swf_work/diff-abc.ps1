# diff-abc.ps1 — compare the DoABC payloads of pristine original vs v4 (ffdec-serialized ABC)
$ErrorActionPreference = 'Stop'

function Get-DoABC([byte[]]$b) {
    $nbits = $b[8] -shr 3
    $rectBytes = [int][Math]::Ceiling((4 * $nbits + 5) / 8.0)
    $pos = 8 + $rectBytes + 4
    while ($pos -lt $b.Length) {
        $hdr = [BitConverter]::ToUInt16($b, $pos)
        $code = $hdr -shr 6
        $len = $hdr -band 0x3F
        $hs = 2
        if ($len -eq 0x3F) { $len = [BitConverter]::ToUInt32($b, $pos + 2); $hs = 6 }
        if ($code -eq 82) {
            # payload = name(u30 len + bytes) + flags(u32) + abc data
            return [pscustomobject]@{ Off = $pos; Hdr = $hs; PayloadLen = $len }
        }
        if ($code -eq 0) { break }
        $pos += $hs + $len
    }
    throw 'DoABC not found'
}

$orig = [System.IO.File]::ReadAllBytes('d:\2026 Projects\Game\swf_work\HeroFighterX_FullVer.orig.swf')
$v4   = [System.IO.File]::ReadAllBytes('d:\2026 Projects\Game\swf_work\v4.swf')

$a = Get-DoABC $orig
$c = Get-DoABC $v4
Write-Output ("orig DoABC: off={0} payload={1}" -f $a.Off, $a.PayloadLen)
Write-Output ("v4   DoABC: off={0} payload={1}" -f $c.Off, $c.PayloadLen)

$la = New-Object byte[] $a.PayloadLen
$lc = New-Object byte[] $c.PayloadLen
[Array]::Copy($orig, $a.Off + $a.Hdr, $la, 0, $a.PayloadLen)
[Array]::Copy($v4,   $c.Off + $c.Hdr, $lc, 0, $c.PayloadLen)

# ABC data starts after name: u30 length + bytes + 4 flags
function AbcDataStart([byte[]]$p) {
    $v = 0; $sh = 0; $i = 0
    while ($true) { $b = $p[$i]; $i++; $v = $v -bor (($b -band 0x7F) -shl $sh); $sh += 7; if (-not ($b -band 0x80)) { break } }
    return $i + $v + 4
}
$d0 = AbcDataStart $la
$d1 = AbcDataStart $lc
Write-Output "abc data start (orig): $d0  (v4): $d1"

$n = [Math]::Min($la.Length, $lc.Length)
$firstDiff = -1
$totalDiff = 0
for ($i = $d0; $i -lt $n; $i++) {
    $j = $i - $d0 + $d1   # align to abc data (name identical anyway)
    if ($la[$i] -ne $lc[$j]) {
        if ($firstDiff -lt 0) { $firstDiff = $i }
        $totalDiff++
    }
}
Write-Output ("FIRST ABC BYTE DIFF at payload offset {0} (0x{0:X})" -f $firstDiff)
Write-Output ("TOTAL DIFFERING BYTES in ABC (min length): {0} of {1} ({2:N2}%)" -f $totalDiff, ($n - $d0), (100.0 * $totalDiff / ($n - $d0)))
Write-Output ("payload length delta: {0}" -f ($lc.Length - $la.Length))

# region histogram of diffs (512KB buckets)
$buck = @{}
for ($i = $d0; $i -lt $n; $i++) {
    $j = $i - $d0 + $d1
    if ($la[$i] -ne $lc[$j]) {
        $k = [int][Math]::Floor(($i - $d0) / 524288)
        if ($buck.ContainsKey($k)) { $buck[$k]++ } else { $buck[$k] = 1 }
    }
}
Write-Output "diff histogram (bucket MB : count) :"
$buck.Keys | Sort-Object | ForEach-Object { Write-Output ("  {0}MB : {1}" -f $_, $buck[$_]) }
