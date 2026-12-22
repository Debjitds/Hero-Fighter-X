$ErrorActionPreference = 'Stop'
$base = "d:\2026 Projects\Game\swf_work\pcode3\scripts"
$new  = "d:\2026 Projects\Game\swf_work\pcode_v3all\scripts"
$changed = @()
$missing = 0
$baseFiles = Get-ChildItem $base -Recurse -File
foreach ($f in $baseFiles) {
    $rel = $f.FullName.Substring($base.Length)
    $g = Join-Path $new $rel.TrimStart('\')
    if (-not (Test-Path $g)) { $missing++; Write-Output "MISSING IN NEW: $rel"; continue }
    $h1 = (Get-FileHash $f.FullName -Algorithm SHA256).Hash
    $h2 = (Get-FileHash $g -Algorithm SHA256).Hash
    if ($h1 -ne $h2) { $changed += $rel }
}
$newCount = (Get-ChildItem $new -Recurse -File).Count
Write-Output "base files: $($baseFiles.Count), new files: $newCount, missing: $missing"
Write-Output "CHANGED FILES:"
$changed | ForEach-Object { Write-Output "  $_" }
