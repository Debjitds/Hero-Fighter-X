# patch-cards.ps1 v2 — set Global.cards_num default array to [127 x20] via 8 single-byte operand flips.
# Base = v6.swf (all-heroes-unlocked flip at 34158228 preserved, untouched here).
# Body 178 (Global static init). Authoritative byte map (verified by hexdump):
#   34082224: 24 01  (push1, value@34082225)
#   34082228: 24 01  (push1, value@34082229)
#   34082230/34/38/42/46/50: 24 00 (value@ +1)
#   34082252: 56 14  (newarray 20)
#   34082254: 61 F0 2A (setproperty cards_num[5488])
$ErrorActionPreference = 'Stop'
$in  = 'd:\2026 Projects\Game\swf_work\v6.swf'
$out = 'd:\2026 Projects\Game\swf_work\mod_cards.swf'
$b = [System.IO.File]::ReadAllBytes($in)
Write-Output "input len: $($b.Length)"

# 1) anchor: newarray20 + setproperty cards_num at 34082252 (5 bytes)
$anchorStart = 34082252
$anchor = [byte[]](0x56,0x14,0x61,0xF0,0x2A)
for($i=0;$i -lt 5;$i++){ if($b[$anchorStart+$i] -ne $anchor[$i]){ throw ("anchor mismatch rel {0}: got {1:X2} want {2:X2}" -f $i,$b[$anchorStart+$i],$anchor[$i]) } }
# uniqueness of the anchor
$lat=[System.Text.Encoding]::GetEncoding(28591)
$hay=$lat.GetString($b)
$pat=$lat.GetString($anchor)
$cnt=0;$from=0; while($true){$i=$hay.IndexOf($pat,$from); if($i -lt 0){break}; $cnt++; $from=$i+1}
Write-Output "anchor (56 14 61 F0 2A) occurrences: $cnt"
if($cnt -ne 1){ throw "anchor not unique ($cnt)" }

# 2) the 8 value operand bytes (byte after each 24 pushbyte)
$flips = @(34082225,34082229,34082231,34082235,34082239,34082243,34082247,34082251)
foreach($a in $flips){
  if($b[$a-1] -ne 0x24){ throw ("byte before $a is not pushbyte 24: got {0:X2}" -f $b[$a-1]) }
  $v=$b[$a]
  if($v -ne 0x00 -and $v -ne 0x01){ throw ("value byte $a not 0/1: got {0:X2}" -f $v) }
}
Write-Output "all 8 value bytes verified (preceded by 24, value in {0,1})"

# 3) flip all 8 to 0x7F (127)
foreach($a in $flips){ $b[$a]=0x7F }
[System.IO.File]::WriteAllBytes($out, $b)

# 4) verify exactly 8 bytes differ
$orig=[System.IO.File]::ReadAllBytes($in)
$diff=0;$where=@()
for($i=0;$i -lt $orig.Length;$i++){ if($orig[$i] -ne $b[$i]){ $diff++; $where+=$i } }
Write-Output "mod_cards.swf written. bytes differing vs v6.swf: $diff at $($where -join ', ')"
if($diff -ne 8){ throw "expected 8 changed bytes, got $diff" }
# confirm the changed offsets are exactly our flips
$sorted = ($where | Sort-Object)
if(($sorted -join ',') -ne ($flips | Sort-Object | Join-String -Separator ',')){ throw "changed offsets != expected flips" }
Write-Output "PATCH OK - cards_num default now [127 x20]"