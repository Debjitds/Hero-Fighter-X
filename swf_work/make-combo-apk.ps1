# make-combo-apk.ps1 — swap v8.swf (unlock + card combo) into a copy of the ORIGINAL APK, strip old sigs
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$orig    = 'D:\Game\HeroFighterX_FullVer-armv8.apk'
$patched = 'D:\Game\swf_work\v8.swf'
$out     = 'D:\Game\HeroFighterX-combo.apk'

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
