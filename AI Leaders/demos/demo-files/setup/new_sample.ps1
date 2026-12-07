# Makes a fresh copy of the lakeside-api sample project in a git repository, ready for a demo.
# Usage: powershell -ExecutionPolicy Bypass -File new_sample.ps1 -Target C:\demo\lakeside-demo      (the folder must not exist yet)
# Run it again with a new folder name to reset a demo.
param([Parameter(Mandatory = $true)][string]$Target)
$ErrorActionPreference = "Stop"
$src = (Resolve-Path (Join-Path $PSScriptRoot "..\lakeside-api")).Path
if (Test-Path $Target) { Write-Host "$Target already exists. Pick a new name."; exit 1 }
New-Item -ItemType Directory -Path $Target | Out-Null
Copy-Item -Path (Join-Path $src "*") -Destination $Target -Recurse -Force
Get-ChildItem -Path $Target -Recurse -Directory -Filter "__pycache__" | Remove-Item -Recurse -Force
Set-Location $Target
git init -q -b main
git config core.autocrlf false
git add -A
git -c user.name="Demo Trainer" -c user.email="trainer@example.invalid" commit -q -m "Start: lakeside-api sample project"
Write-Host "Created $Target with a clean git history."
Write-Host "Run the tests: python -m unittest discover -s tests"
