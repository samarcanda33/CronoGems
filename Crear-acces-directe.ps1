# CronoGems .: crea l'accés directe que obre l'app en una finestra pròpia
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName PresentationFramework
function Avis($text, $icon) { [System.Windows.MessageBox]::Show($text, 'CronoGems .:', 'OK', $icon) | Out-Null }
try {
  $dir  = Split-Path -Parent $MyInvocation.MyCommand.Path
  $html = Get-ChildItem -LiteralPath $dir -Filter '*.html' | Where-Object { $_.Name -match '^(CronoGems|index)\.html$' } | Select-Object -First 1
  if (-not $html) { Avis "No trobo CronoGems.html en aquesta carpeta:`n$dir`n`nPosa aquest fitxer a la mateixa carpeta que CronoGems.html." 'Error'; exit 1 }
  $ico  = Join-Path $dir 'CronoGems.ico'
  $cands = @(
    "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
    "$env:LOCALAPPDATA\Microsoft\Edge\Application\msedge.exe",
    "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
    "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
    "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe")
  $nav = $cands | Where-Object { $_ -and (Test-Path -LiteralPath $_) } | Select-Object -First 1
  if (-not $nav) { Avis "No trobo Microsoft Edge ni Google Chrome en aquest ordinador." 'Error'; exit 1 }
  $url = (New-Object System.Uri($html.FullName)).AbsoluteUri
  $ws  = New-Object -ComObject WScript.Shell
  $llocs = @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('Programs'))
  foreach ($l in $llocs) {
    $old = Join-Path $l 'CronoGems.lnk'
    $lnk = $ws.CreateShortcut($old)
    $lnk.TargetPath = $nav
    $lnk.Arguments = "--app=`"$url`" --window-size=1200,900"
    $lnk.WorkingDirectory = $dir
    if (Test-Path -LiteralPath $ico) { $lnk.IconLocation = "$ico,0" }
    $lnk.Description = 'CronoGems .: control horari personal'
    $lnk.Save()
  }
  Avis "Fet! Ja tens CronoGems a l'escriptori i al menu Inici.`n`nS'obrira en una finestra propia amb la icona del rellotge de sorra.`nSi vols, fes-hi clic dret a la barra de tasques i tria 'Ancora a la barra de tasques'." 'Information'
} catch {
  Avis ("No s'ha pogut crear l'acces directe:`n" + $_.Exception.Message) 'Error'
  exit 1
}
