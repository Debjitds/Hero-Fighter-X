# make-combo-training-apk.ps1 â€” swap v11.swf (unlock + cards + training combo) into a copy of the ORIGINAL APK, strip old sigs
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$orig    = 'D:\Game\HeroFighterX_FullVer-armv8.apk'
$patched = 'D:\Game\swf_work\v11.swf'
$out     = 'D:\Game\HeroFighterX-combo-stamina-unsigned.apk'
$final   = 'D:\Game\HeroFighterX-combo-stamina.apk'

Copy-Item $orig $out -Force
$zip = [System.IO.Compression.ZipFile]::Open($out, [System.IO.Compression.ZipArchiveMode]::Update)
try {
    $old = $zip.GetEntry('assets/HeroFighterX_FullVer.swf')
    if (-not $old) { throw 'SWF entry not found in APK' }
    $old.Delete()
    $new = $zip.CreateEntry('assets/HeroFighterX_FullVer.swf', [System.IO.Compression.CompressionLevel]::Optimal)
    $src = [System.IO.File]::OpenRead($patched)
    $dst = $new.Open()
    $src.CopyTo($dst)
    $dst.Close(); $src.Close()
    foreach ($e in @($zip.Entries)) {
        if ($e.FullName -match '^META-INF/(.*\.(RSA|DSA|EC|SF|MF))$') {
            Write-Output ("stripped: " + $e.FullName)
            $e.Delete()
        }
    }
} finally {
    $zip.Dispose()
}
Write-Output 'SWF SWAP DONE'

# verify SWF entry == v11.swf and untouched originals
$v9 = [System.IO.File]::ReadAllBytes($patched)
$zip2 = [System.IO.Compression.ZipFile]::OpenRead($out)
try {
    $e = $zip2.GetEntry('assets/HeroFighterX_FullVer.swf')
    if ($e.Length -ne $v9.Length) { throw "SWF entry size mismatch: $($e.Length) vs $($v9.Length)" }
    $ms = New-Object System.IO.MemoryStream
    $e.Open().CopyTo($ms)
    $got = $ms.ToArray()
    for ($i = 0; $i -lt $v9.Length; $i++) { if ($got[$i] -ne $v9[$i]) { throw "SWF entry byte mismatch at $i" } }
    Write-Output "SWF entry verified == v11.swf ($($v9.Length) bytes)"

    foreach ($name in @('classes.dex','resources.arsc','lib/arm64-v8a/libCore.so')) {
        $eo = (New-Object System.IO.Compression.ZipArchive([System.IO.File]::OpenRead($orig))).GetEntry($name)
        $en = $zip2.GetEntry($name)
        $mo = New-Object System.IO.MemoryStream; $eo.Open().CopyTo($mo)
        $mn = New-Object System.IO.MemoryStream; $en.Open().CopyTo($mn)
        $bo = $mo.ToArray(); $bn = $mn.ToArray()
        if ($bo.Length -ne $bn.Length) { throw "$name size differs" }
        for ($i = 0; $i -lt $bo.Length; $i++) { if ($bo[$i] -ne $bn[$i]) { throw "$name byte differs at $i" } }
        Write-Output "$name byte-identical to original ($($bo.Length) bytes)"
    }
} finally {
    $zip2.Dispose()
}

# sign
java -jar D:\Game\tools\uber-apk-signer.jar --apks $out --overwrite 2>&1 | Select-Object -Last 15
if (Test-Path $final) { Remove-Item $final -Force }
Move-Item $out $final
Write-Output "FINAL: $final"


