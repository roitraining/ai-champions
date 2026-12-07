# Builds the Demo 4 repository: the sample project plus an automatic pricing-rule check that runs after every edit.
# Usage: powershell -ExecutionPolicy Bypass -File setup_demo4.ps1 -Target C:\demo\lakeside-d4      (the folder must not exist yet)
param([Parameter(Mandatory = $true)][string]$Target)
$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
$src = (Resolve-Path (Join-Path $here "..\lakeside-api")).Path
if (Test-Path $Target) { Write-Host "$Target already exists. Pick a new name."; exit 1 }
New-Item -ItemType Directory -Path $Target | Out-Null
Copy-Item -Path (Join-Path $src "*") -Destination $Target -Recurse -Force
Get-ChildItem -Path $Target -Recurse -Directory -Filter "__pycache__" | Remove-Item -Recurse -Force
Copy-Item -Path (Join-Path $here "overlay\.claude") -Destination $Target -Recurse -Force
Set-Location $Target
git init -q -b main
git config core.autocrlf false
git add -A
git -c user.name="Demo_Trainer" -c user.email="trainer@example.invalid" commit -q -m "Start: lakeside-api sample project"
Write-Host "Created $Target. The rule check runs by itself after every edit Claude makes."