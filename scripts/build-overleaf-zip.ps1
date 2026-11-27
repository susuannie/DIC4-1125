# Build an Overleaf-ready zip from paper/ (main.tex at the zip root).
# Usage: powershell -ExecutionPolicy Bypass -File scripts/build-overleaf-zip.ps1
$ErrorActionPreference = 'Stop'
$root  = Split-Path -Parent $PSScriptRoot
$src   = Join-Path $root 'paper'
$dist  = Join-Path $root 'dist'
$zip   = Join-Path $dist 'musicmcp-overleaf.zip'

New-Item -ItemType Directory -Force $dist | Out-Null
if (Test-Path $zip) { Remove-Item $zip -Force }

$exclude = '\.(aux|bbl|blg|log|out|toc|pdf|fls|fdb_latexmk)$|\.synctex\.gz$'
$files = Get-ChildItem $src -File -Recurse | Where-Object { $_.Name -notmatch $exclude }
if (-not ($files.Name -contains 'main.tex')) { throw 'paper/main.tex not found' }

# Pass the files themselves (not the folder) so main.tex sits at the zip root.
# paper/ is flat (figures are TikZ), so no subfolders need to be preserved.
Compress-Archive -Path $files.FullName -DestinationPath $zip
Write-Host "Created $zip"
