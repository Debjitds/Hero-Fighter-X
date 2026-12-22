# verify-apk.ps1 — confirm embedded SWF == mod.swf, and all non-SWF/non-META-INF entries unchanged vs original.
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$orig = 'd:\2026 Projects\Game\HeroFighterX-unlock.apk'
$mod  = 'd:\2026 Projects\Game\HeroFighterX-ch_mp-modified.apk'
$swf  = 'd:\2026 Projects\Game\swf_work\ch_mp.swf'
$signaturePattern = '^META-INF/(MANIFEST\.MF|[^/]+\.(SF|RSA|DSA|EC))$'

function Get-EntryMap($path) {
    $z = [System.IO.Compression.ZipFile]::OpenRead($path)
    $m = New-Object 'System.Collections.Generic.Dictionary[string,object]' ([System.StringComparer]::Ordinal)
    try {
        foreach ($e in $z.Entries) {
            if ($m.ContainsKey($e.FullName)) { throw "Duplicate ZIP entry: $($e.FullName)" }
            $stream = $e.Open()
            try { $hash = (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash }
            finally { $stream.Dispose() }
            $m[$e.FullName] = @{ hash=$hash; len=$e.Length; comp=$e.CompressedLength }
        }
    } finally { $z.Dispose() }
    return $m
}

# 1) extract SWF from mod and compare to mod.swf
$z = [System.IO.Compression.ZipFile]::OpenRead($mod)
$e = $z.GetEntry('assets/HeroFighterX_FullVer.swf')
$ms = New-Object System.IO.MemoryStream
$s = $e.Open(); $s.CopyTo($ms); $s.Close(); $z.Dispose()
$embedded = $ms.ToArray()
$expected = [System.IO.File]::ReadAllBytes($swf)
$same = ($embedded.Length -eq $expected.Length)
if ($same) { for ($i=0;$i -lt $embedded.Length;$i++){ if($embedded[$i] -ne $expected[$i]){$same=$false;break} } }
Write-Output ("embedded SWF len={0} expected={1} byteIdentical={2}" -f $embedded.Length,$expected.Length,$same)
if (-not $same) { throw 'embedded SWF mismatch' }

# 2) compare entries
$mo = Get-EntryMap $orig
$mm = Get-EntryMap $mod
$changed=@(); $missing=@(); $added=@()
foreach ($k in $mo.Keys) {
    if ($k -eq 'assets/HeroFighterX_FullVer.swf') { continue }
    if ($k -match $signaturePattern) { continue }
    if (-not $mm.ContainsKey($k)) { $missing += $k; continue }
    if ($mo[$k].hash -ne $mm[$k].hash -or $mo[$k].len -ne $mm[$k].len) { $changed += $k }
}
foreach ($k in $mm.Keys) {
    if ($k -match $signaturePattern) { continue }
    if (-not $mo.ContainsKey($k)) { $added += $k }
}
Write-Output ("orig entries={0} mod entries={1}" -f $mo.Count,$mm.Count)
Write-Output ("non-SWF changed={0} missing={1} added={2}" -f $changed.Count,$missing.Count,$added.Count)
if ($changed.Count) { Write-Output ("CHANGED: " + ($changed -join ', ')) }
if ($missing.Count) { Write-Output ("MISSING: " + ($missing -join ', ')) }
if ($added.Count) { Write-Output ("ADDED: " + ($added -join ', ')) }
# show SWF entry crc difference (expected to differ)
Write-Output ("SWF base SHA256={0} len={1} | mod SHA256={2} len={3}" -f $mo['assets/HeroFighterX_FullVer.swf'].hash,$mo['assets/HeroFighterX_FullVer.swf'].len,$mm['assets/HeroFighterX_FullVer.swf'].hash,$mm['assets/HeroFighterX_FullVer.swf'].len)
if ($changed.Count -or $missing.Count -or $added.Count) { throw 'unexpected entry differences' }
$ms.Dispose()
Write-Output 'APK VERIFY PASS: only SWF + signing entries differ; all other entry SHA256 hashes identical'