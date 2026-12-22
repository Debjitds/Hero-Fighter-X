$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$orig=[System.IO.Compression.ZipFile]::OpenRead('d:\2026 Projects\Game\HeroFighterX_FullVer-armv8.apk')
$mod=[System.IO.Compression.ZipFile]::OpenRead('d:\2026 Projects\Game\HeroFighterX-modified.apk')
$sha=[System.Security.Cryptography.SHA256]::Create()
function Get-Sha($z,$n){
  $e=$z.GetEntry($n); if(-not $e){return 'MISSING'}
  $s=$e.Open(); $ms=New-Object System.IO.MemoryStream; $s.CopyTo($ms); $s.Close()
  return ([BitConverter]::ToString($sha.ComputeHash($ms.ToArray())) -replace '-','').ToLower()
}
$names=@('classes.dex','resources.arsc','AndroidManifest.xml')
foreach($e in $orig.Entries){ if($e.FullName -match '^lib/.*\.so$'){ $names += $e.FullName } }
foreach($n in $names){
  $a=Get-Sha $orig $n; $b=Get-Sha $mod $n
  $st=if($a -eq $b){'SAME'}else{'DIFF'}
  Write-Output ("{0,-46} {1}" -f $n,$st)
}
$so=Get-Sha $orig 'assets/HeroFighterX_FullVer.swf'; $sm=Get-Sha $mod 'assets/HeroFighterX_FullVer.swf'
Write-Output ("{0,-46} {1}" -f 'assets/HeroFighterX_FullVer.swf',$(if($so -eq $sm){'SAME (unexpected!)'}else{'DIFF (expected)'}))
$orig.Dispose();$mod.Dispose()