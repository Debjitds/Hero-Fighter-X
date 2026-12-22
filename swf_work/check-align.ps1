# check-align.ps1 — parse ZIP structures, report data-offset alignment of stored entries
param([string]$ApkPath)
$ErrorActionPreference = 'Stop'
function Get-AlignInfo($path) {
    $bytes = [System.IO.File]::ReadAllBytes($path)
    # find End of Central Directory (scan tail)
    $eocd = -1
    for ($i = $bytes.Length - 22; $i -gt $bytes.Length - 66000; $i--) {
        if ($bytes[$i] -eq 0x50 -and $bytes[$i+1] -eq 0x4b -and $bytes[$i+2] -eq 0x05 -and $bytes[$i+3] -eq 0x06) { $eocd = $i; break }
    }
    if ($eocd -lt 0) { throw "$path : EOCD not found" }
    $cdCount = [BitConverter]::ToUInt16($bytes, $eocd + 10)
    $cdOff   = [BitConverter]::ToUInt32($bytes, $eocd + 16)
    $p = $cdOff
    Write-Output ("=== {0} (entries: {1}) ===" -f (Split-Path $path -Leaf), $cdCount)
    for ($n = 0; $n -lt $cdCount; $n++) {
        if ($bytes[$p] -ne 0x50 -or $bytes[$p+1] -ne 0x4b -or $bytes[$p+2] -ne 0x01 -or $bytes[$p+3] -ne 0x02) { throw "CD parse fail at $n" }
        $method   = [BitConverter]::ToUInt16($bytes, $p + 10)
        $nameLen  = [BitConverter]::ToUInt16($bytes, $p + 28)
        $extraLen = [BitConverter]::ToUInt16($bytes, $p + 30)
        $commentLen = [BitConverter]::ToUInt16($bytes, $p + 32)
        $lho      = [BitConverter]::ToUInt32($bytes, $p + 42)
        $name     = [System.Text.Encoding]::ASCII.GetString($bytes, $p + 46, $nameLen)
        if ($name -match '\.so$' -or $name -eq 'resources.arsc' -or $name -eq 'assets/HeroFighterX_FullVer.swf') {
            # read local header for its extra field length
            $lNameLen  = [BitConverter]::ToUInt16($bytes, $lho + 26)
            $lExtraLen = [BitConverter]::ToUInt16($bytes, $lho + 28)
            $dataOff   = $lho + 30 + $lNameLen + $lExtraLen
            $mod4  = $dataOff % 4
            $mod4096 = $dataOff % 4096
            $mod16k  = $dataOff % 16384
            if ($name -match '\.so$' -and ($method -ne 0 -or $mod4096 -ne 0)) { throw "Native library storage/alignment invalid: $name" }
            if ($name -eq 'resources.arsc' -and ($method -ne 0 -or $mod4 -ne 0)) { throw 'Resource table storage/alignment invalid' }
            Write-Output ("{0}  method={1} dataOff={2} %4={3} %4096={4} %16384={5}" -f $name, $method, $dataOff, $mod4, $mod4096, $mod16k)
        }
        $p += 46 + $nameLen + $extraLen + $commentLen
    }
}
if ($ApkPath) {
    Get-AlignInfo $ApkPath
} else {
    Get-AlignInfo 'd:\2026 Projects\Game\HeroFighterX_FullVer-armv8.apk'
    Get-AlignInfo 'd:\2026 Projects\Game\HeroFighterX-mod-v3.apk'
    Get-AlignInfo 'd:\2026 Projects\Game\HeroFighterX-control.apk'
}
