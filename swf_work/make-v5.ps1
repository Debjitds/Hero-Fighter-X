# make-v4.ps1 ??? swap v5.swf into a copy of the ORIGINAL APK
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$orig    = 'd:\2026 Projects\Game\HeroFighterX_FullVer-armv8.apk'
$patched = 'd:\2026 Projects\Game\swf_work\v5.swf'
$out     = 'd:\2026 Projects\Game\HeroFighterX-diag-v5null.apk'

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
Write-Output 'V4 SWAP DONE'

