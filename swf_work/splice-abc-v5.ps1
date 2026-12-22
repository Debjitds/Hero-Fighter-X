# splice-abc.ps1 ??? inject v3b's DoABC tag bytes into the PRISTINE original SWF.
# Everything except the single ABC tag stays bit-identical to the original file.
$ErrorActionPreference = 'Stop'

function Parse-SwfTags([byte[]]$b, [string]$label) {
    # header: sig(3) ver(1) len(4) rect fps(2) frames(2)
    $sig = [System.Text.Encoding]::ASCII.GetString($b[0..2])
    $ver = $b[3]
    $fileLen = [BitConverter]::ToUInt32($b, 4)
    $nbits = $b[8] -shr 3
    $rectBytes = [int][Math]::Ceiling((4 * $nbits + 5) / 8.0)
    $tagsStart = 8 + $rectBytes + 4
    Write-Output ("[$label] sig=$sig ver=$ver fileLen=$fileLen nbits=$nbits rectBytes=$rectBytes tagsStart=$tagsStart")
    $pos = $tagsStart
    while ($pos -lt $b.Length) {
        $hdr = [BitConverter]::ToUInt16($b, $pos)
        $code = $hdr -shr 6
        $len = $hdr -band 0x3F
        $hdrSize = 2
        if ($len -eq 0x3F) { $len = [BitConverter]::ToUInt32($b, $pos + 2); $hdrSize = 6 }
        if ($code -eq 82) {
            Write-Output ("[$label] DoABC at $pos hdrSize=$hdrSize payloadLen=$len")
            return [pscustomobject]@{ Sig = $sig; Ver = $ver; TagsStart = $tagsStart; TagOff = $pos; HdrSize = $hdrSize; PayloadLen = $len }
        }
        if ($code -eq 0) { break }
        $pos += $hdrSize + $len
    }
    throw "[$label] DoABC tag not found"
}

$orig  = [System.IO.File]::ReadAllBytes('d:\2026 Projects\Game\swf_work\HeroFighterX_FullVer.orig.swf')
$v3b   = [System.IO.File]::ReadAllBytes('d:\2026 Projects\Game\swf_work\v5null-ffdec.swf')

$a = Parse-SwfTags $orig 'ORIG'
$c = Parse-SwfTags $v3b  'V3B'

# payload = ABC name(u30 len)+bytes + flags(u32) + abc data ??? take whole v3b tag payload
$v3Payload = New-Object byte[] $c.PayloadLen
[Array]::Copy($v3b, $c.TagOff + $c.HdrSize, $v3Payload, 0, $c.PayloadLen)

$newTotal = $a.PayloadLen + $c.PayloadLen
$useLong = $c.PayloadLen -gt 0x3E
if (-not $useLong) { throw "payload unexpectedly small - long header required" }
$hdrBytes = New-Object byte[] 6
[BitConverter]::GetBytes([uint16]((82 -shl 6) -bor 0x3F)).CopyTo($hdrBytes, 0)
[BitConverter]::GetBytes([uint32]$c.PayloadLen).CopyTo($hdrBytes, 2)

$outStream = New-Object System.IO.MemoryStream
# everything before the tag
$outStream.Write($orig, 0, $a.TagOff)
$outStream.Write($hdrBytes, 0, 6)
$outStream.Write($v3Payload, 0, $c.PayloadLen)
# everything after the original tag
$after = ($a.TagOff + $a.HdrSize + $a.PayloadLen)
$outStream.Write($orig, $after, $orig.Length - $after)
$result = $outStream.ToArray()
$outStream.Dispose()

# fix SWF FileLength (FWS stores uncompressed total size)
if ($a.Sig -eq 'FWS') {
    $lenBytes = [BitConverter]::GetBytes([uint32]$result.Length)
    [Array]::Copy($lenBytes, 0, $result, 4, 4)
} else { Write-Output 'NOTE: not FWS, leaving length field as-is' }

[System.IO.File]::WriteAllBytes('d:\2026 Projects\Game\swf_work\v5.swf', $result)
Write-Output ("v5.swf written: {0} bytes (orig {1}, delta {2})" -f $result.Length, $orig.Length, ($result.Length - $orig.Length))

# prove: byte-identical to ORIGINAL everywhere except the DoABC tag region
$diffOutside = 0
$origTagStart = $a.TagOff
$origTagEnd = $a.TagOff + $a.HdrSize + $a.PayloadLen      # exclusive in orig
$v4TagEnd   = $a.TagOff + 6 + $c.PayloadLen               # exclusive in v4
for ($i = 0; $i -lt $origTagStart; $i++) { if ($orig[$i] -ne $result[$i]) { $diffOutside++; if ($diffOutside -lt 4) { Write-Output "pre-tag diff at $i" } } }
$tailOrigOff = $origTagEnd
$tailV4Off   = $v4TagEnd
for ($i = 0; $i -lt ($orig.Length - $origTagEnd); $i++) { if ($orig[$tailOrigOff + $i] -ne $result[$tailV4Off + $i]) { $diffOutside++; if ($diffOutside -lt 4) { Write-Output "post-tag diff at orig offset $tailOrigOff+$i" } } }
Write-Output "DIFFS OUTSIDE DoABC TAG (excluding header length field): $diffOutside"

