# diff-45.ps1 — byte-diff the DoABC payloads of v4 (crashes) vs v5null (runs)
$ErrorActionPreference = 'Stop'

function Get-DoABC([byte[]]$b) {
    $nbits = ($b[8] -shr 3)
    $rectBytes = [int][Math]::Ceiling((4 * $nbits + 5) / 8.0)
    $pos = 8 + $rectBytes + 4
    while ($pos -lt $b.Length) {
        $hdr = [BitConverter]::ToUInt16($b, $pos)
        $code = $hdr -shr 6
        $len = $hdr -band 0x3F
        $hs = 2
        if ($len -eq 0x3F) { $len = [BitConverter]::ToUInt32($b, $pos + 2); $hs = 6 }
        if ($code -eq 82) { return [pscustomobject]@{ Off = $pos; Hdr = $hs; PayloadLen = $len } }
        if ($code -eq 0) { break }
        $pos += $hs + $len
    }
    throw 'no DoABC'
}

$v4 = [System.IO.File]::ReadAllBytes('d:\2026 Projects\Game\swf_work\v4.swf')
$v5 = [System.IO.File]::ReadAllBytes('d:\2026 Projects\Game\swf_work\v5.swf')
$a = Get-DoABC $v4
$c = Get-DoABC $v5
Write-Output ("v4 DoABC off={0} len={1} | v5 DoABC off={0} len={2}" -f $a.Off, $a.PayloadLen, $c.PayloadLen)

# ABC payload starts after tag hdr; align byte-by-byte over min length
$la = New-Object byte[] $a.PayloadLen
$lc = New-Object byte[] $c.PayloadLen
[Array]::Copy($v4, $a.Off + $a.Hdr, $la, 0, $a.PayloadLen)
[Array]::Copy($v5, $c.Off + $c.Hdr, $lc, 0, $c.PayloadLen)
$n = [Math]::Min($la.Length, $lc.Length)
$runs = @(); $start = -1; $prev = -2
for ($i = 0; $i -lt $n; $i++) {
    if ($la[$i] -ne $lc[$i]) {
        if ($start -lt 0) { $start = $i }
        elseif ($i -ne ($prev + 1)) { $runs += ,@($start, $prev); $start = $i }
        $prev = $i
    }
}
if ($start -ge 0) { $runs += ,@($start, $prev) }
Write-Output "DIFF RUNS: $($runs.Count)"
foreach ($r in $runs) {
    $s = $r[0]; $e = $r[1]
    $h4 = ($la[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' '
    $h5 = ($lc[$s..$e] | ForEach-Object { $_.ToString('X2') }) -join ' '
    Write-Output ("  run at payload {0} (0x{0:X}) len {1}: v4=[{2}] v5=[{3}]" -f $s, ($e - $s + 1), $h4, $h5)
}
Write-Output ("length delta v4-v5: {0}" -f ($la.Length - $lc.Length))
