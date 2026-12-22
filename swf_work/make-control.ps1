# make-control.ps1 — original APK with old signatures stripped (then re-signed externally).
# SWF/dex/arsc/lib: NO content changes at all.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$orig = 'd:\2026 Projects\Game\HeroFighterX_FullVer-armv8.apk'
$out  = 'd:\2026 Projects\Game\HeroFighterX-control.apk'

Copy-Item $orig $out -Force
$zip = [System.IO.Compression.ZipFile]::Open($out, [System.IO.Compression.ZipArchiveMode]::Update)
try {
    foreach ($e in @($zip.Entries)) {
        if ($e.FullName -match '^META-INF/(.*\.(RSA|DSA|EC|SF|MF))$') {
            Write-Output ("stripped: " + $e.FullName)
            $e.Delete()
        }
    }
} finally {
    $zip.Dispose()
}
Write-Output 'CONTROL READY FOR SIGNING'
