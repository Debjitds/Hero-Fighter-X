# make-modified.ps1 — swap mod.swf into a copy of the ORIGINAL APK, strip signatures.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = Split-Path $PSScriptRoot -Parent
$orig = Join-Path $root 'HeroFighterX-unlock.apk'
$base = Join-Path $PSScriptRoot 'ch_mp-base.swf'
$patched = Join-Path $PSScriptRoot 'ch_mp.swf'
$out = Join-Path $root 'HeroFighterX-ch_mp-modified.apk'
$entryName = 'assets/HeroFighterX_FullVer.swf'
$classes = Join-Path $PSScriptRoot 'findraw'
$ffdec = 'C:\Program Files (x86)\FFDec\lib\ffdec_lib.jar'
$ecj = Join-Path $root 'tools\ecj.jar'
$signer = Join-Path $root 'tools\uber-apk-signer.jar'
if (Test-Path $out) { throw 'Output already exists; preserve it until explicitly replacing the build.' }

$inputZip = [System.IO.Compression.ZipFile]::OpenRead($orig)
try {
    $entry = $inputZip.GetEntry($entryName)
    if (-not $entry) { throw 'Base APK has no game SWF' }
    $src = $entry.Open()
    $dst = [System.IO.File]::Create($base)
    try { $src.CopyTo($dst) } finally { $dst.Dispose(); $src.Dispose() }
} finally { $inputZip.Dispose() }
if ((Get-FileHash $base).Hash -ne (Get-FileHash (Join-Path $PSScriptRoot 'v6.swf')).Hash) {
    throw 'Unlock APK does not match the inspected unlock SWF'
}
& java -jar $ecj -cp $ffdec -source 8 -target 8 -encoding UTF-8 -nowarn -d $classes (Join-Path $classes 'Patch.java')
if ($LASTEXITCODE -ne 0) { throw 'Patcher compilation failed' }
& java -cp "$classes;$(Split-Path $ffdec)\*" Patch $base $patched
if ($LASTEXITCODE -ne 0) { throw 'SWF patch verification failed' }
Copy-Item $orig $out
$zip = [System.IO.Compression.ZipFile]::Open($out, [System.IO.Compression.ZipArchiveMode]::Update)
try {
    $old = $zip.GetEntry('assets/HeroFighterX_FullVer.swf')
    if (-not $old) { throw 'SWF entry not found in APK' }
    $old.Delete()
    $new = $zip.CreateEntry('assets/HeroFighterX_FullVer.swf', [System.IO.Compression.CompressionLevel]::Optimal)
    $src = [System.IO.File]::OpenRead($patched)
    $dst = $new.Open()
    try { $src.CopyTo($dst) } finally { $dst.Dispose(); $src.Dispose() }
    foreach ($e in @($zip.Entries)) {
        if ($e.FullName -match '^META-INF/(.*\.(RSA|DSA|EC|SF|MF))$') {
            Write-Output ("stripped: " + $e.FullName)
            $e.Delete()
        }
    }
} finally {
    $zip.Dispose()
}
& java -jar $signer -a $out --overwrite
if ($LASTEXITCODE -ne 0) { throw 'APK alignment/signing failed' }
Write-Output "BUILD COMPLETE: $out"