$ErrorActionPreference = 'Stop'
$o = Get-Content "d:\2026 Projects\Game\swf_work\pcode_single\scripts\Data\Global.pcode"
$v = Get-Content "d:\2026 Projects\Game\swf_work\v3bcheck\scripts\Data\Global.pcode"

function Norm([string]$s) {
    $t = $s.Trim()
    if ($t -match '^ofs[0-9a-f]+:$') { return '@LABEL' }          # label definition
    $t = $t -replace 'ofs[0-9a-f]+', '@O'                          # operands referencing labels
    $t = $t -replace 'label\d*', '@L'
    return $t
}

$real = 0
for ($i = 0; $i -lt $o.Count; $i++) {
    if ($o[$i] -eq $v[$i]) { continue }
    if ((Norm $o[$i]) -eq (Norm $v[$i])) { continue }              # pure label rename
    $real++
    Write-Output ("REAL DIFF L{0}: [{1}] => [{2}]" -f ($i + 1), $o[$i].Trim(), $v[$i].Trim())
}
Write-Output "REAL (semantic) DIFFS: $real"
