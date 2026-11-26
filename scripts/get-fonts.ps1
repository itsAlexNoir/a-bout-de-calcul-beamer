# Download Jost (SIL OFL) from the Google Fonts repository and write the three
# static weights the theme uses into fonts\:
#   Jost-SemiBold.ttf (600), Jost-Bold.ttf (700), Jost-ExtraBold.ttf (800)
# Needs: Python 3 with fonttools  (pip install fonttools)
# Run:   powershell -ExecutionPolicy Bypass -File scripts\get-fonts.ps1
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Out  = Join-Path $Root "fonts"
$Tmp  = Join-Path ([System.IO.Path]::GetTempPath()) ("jost-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $Tmp | Out-Null

try {
  $vf = Join-Path $Tmp "Jost-VF.ttf"
  Write-Host "Downloading Jost (variable) from google/fonts ..."
  Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/google/fonts/raw/main/ofl/jost/Jost%5Bwght%5D.ttf" -OutFile $vf
  try { Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/google/fonts/raw/main/ofl/jost/OFL.txt" -OutFile (Join-Path $Out "OFL-Jost.txt") } catch {}

  foreach ($p in @(@(600,"SemiBold"), @(700,"Bold"), @(800,"ExtraBold"))) {
    $target = Join-Path $Out ("Jost-" + $p[1] + ".ttf")
    Write-Host "  instancing wght=$($p[0]) -> $target"
    python -m fontTools.varLib.instancer $vf "wght=$($p[0])" --update-name-table -o $target
    if ($LASTEXITCODE -ne 0) { python -m fontTools.varLib.instancer $vf "wght=$($p[0])" -o $target }
  }
  Write-Host "Done. Rebuild your deck; the log line starting with [abdc] should say 'display: Jost'."
}
catch {
  Write-Host "Failed: $_"
  Write-Host "Get Jost from https://fonts.google.com/specimen/Jost and copy static\Jost-SemiBold.ttf,"
  Write-Host "Jost-Bold.ttf and Jost-ExtraBold.ttf into fonts\."
  exit 1
}
finally { Remove-Item -Recurse -Force $Tmp }
