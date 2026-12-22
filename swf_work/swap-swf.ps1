# swap-swf.ps1 — Replace only the SWF entry inside a copy of the ORIGINAL APK
# (no apktool rebuild -> resources.arsc / classes.dex stay byte-identical)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$orig    = 'd:\2026 Projects\Game\HeroFighterX_FullVer-armv8.apk'
$patched = 'd:\2026 Projects\Game\swf_work\HeroFighterX_FullVer.patched.swf'
$out     = 'd:\2026 Projects\Game\HeroFighterX-mod-v2.apk'

Copy-Item $orig $out -Force
$zip = [System.IO.Compression.ZipFile]::Open($out, [System.IO.Compression.ZipArchiveMode]::Update)
try {
    # sanity: only air.com.martialstudio HEROFIGHTER SWF expected
    $old = $zip.GetEntry('assets/HeroFighterX_FullVer.swf')
    if (-not $old) { throw 'SWF entry not found in APK' }
    Write-Host ("removing old SWF: {0} bytes" -f $old.Length)
    $old.Delete()

    $new = $zip.CreateEntry('assets/HeroFighterX_FullVer.swf', [System.IO.Compression.CompressionLevel]::Optimal)
    $src = [System.IO.File]::OpenRead($patched)
    $dst = $new.Open()
    $src.CopyTo($dst)
    $dst.Close(); $src.Close()
    Write-Host ("added patched SWF: {0} bytes" -f $new.Length)

    # Strip old v1 signature files so re-signing is clean
    foreach ($e in @($zip.Entries)) {
        if ($e.FullName -match '^META-INF/(.*\.(RSA|DSA|EC|SF|MF))$') {
            Write-Host ("deleting old signature: " + $e.FullName)
            $e.Delete()
        }
    }
} finally {
    $zip.Dispose()
}
Write-Host 'DONE'
