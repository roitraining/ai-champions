# Builds the working folders for Demos 1 to 5 under C:\demo, ready to use. Safe to run again: it deletes and rebuilds the folder it is asked to.
# Works from wherever the demo-files folder lives. Usage, from inside demo-files:
#   powershell -ExecutionPolicy Bypass -File .\setup\prepare_class.ps1                (all five)
#   powershell -ExecutionPolicy Bypass -File .\setup\prepare_class.ps1 -Demo 2        (one demo, as a reset)
# It also copies each demo's request text to C:\demo\requests, and writes C:\demo\reset.ps1 so a demo can be reset from anywhere.
# Close any window or Claude Code session that is inside a demo folder first, or Windows will not let it be deleted.
param([ValidateSet("1", "2", "3", "4", "5", "all")][string]$Demo = "all", [string]$Root = "C:\demo")
$ErrorActionPreference = "Stop"
$files = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
if (-not (Test-Path $Root)) { New-Item -ItemType Directory -Path $Root | Out-Null }

# request texts, in one fixed place
$req = Join-Path $Root "requests"
New-Item -ItemType Directory -Force -Path $req | Out-Null
$map = @{
    "demo1-request.txt"         = "demo1-claude-acts\request.txt"
    "demo1-chat-reply.md"       = "demo1-claude-acts\chat_reply_example.md"
    "demo2-request.txt"         = "demo2-done-is-not-right\request.txt"
    "demo2-request-backup.txt"  = "demo2-done-is-not-right\request_backup.txt"
    "demo4-request.txt"         = "demo4-enforced-rule\request.txt"
    "demo4-request-backup.txt"  = "demo4-enforced-rule\request_backup.txt"
}
foreach ($k in $map.Keys) { Copy-Item (Join-Path $files $map[$k]) (Join-Path $req $k) -Force }

# a reset command that works from any folder
$self = Join-Path $PSScriptRoot "prepare_class.ps1"
[IO.File]::WriteAllText((Join-Path $Root "reset.ps1"), "param([string]`$Demo = `"all`")`r`n& `"$self`" -Demo `$Demo`r`n", (New-Object Text.UTF8Encoding($false)))

$todo = if ($Demo -eq "all") { @("1", "2", "3", "4", "5") } else { @($Demo) }
foreach ($d in $todo) {
    $target = Join-Path $Root "lakeside-d$d"
    if (Test-Path $target) {
        try { Remove-Item -Recurse -Force $target } catch { Write-Host "[fail] Cannot delete $target. Close any window or Claude Code session that is inside it, then run this again."; exit 1 }
    }
    if ($d -eq "3") {
        Copy-Item (Join-Path $files "demo3-data-boundary") $target -Recurse -Force
        if ((Test-Path (Join-Path $target "customers.csv")) -and (Test-Path (Join-Path $target ".claude\settings.json"))) { Write-Host "[ ok ] Demo 3 ready: $target (fictional customer file, with the rule that blocks Claude from reading it)" } else { Write-Host "[fail] Demo 3 files are missing in $target"; exit 1 }
        continue
    }
    if ($d -eq "5") {
        Copy-Item (Join-Path $files "demo5-first-pilot") $target -Recurse -Force
        if ((Test-Path (Join-Path $target "team_description.md")) -and (Test-Path (Join-Path $target "claude_prompt.txt"))) { Write-Host "[ ok ] Demo 5 ready: $target (fictional team description and the prompt to paste)" } else { Write-Host "[fail] Demo 5 files are missing in $target"; exit 1 }
        continue
    }
    $script = if ($d -eq "4") { Join-Path $files "demo4-enforced-rule\setup_demo4.ps1" } else { Join-Path $files "setup\new_sample.ps1" }
    $ErrorActionPreference = "Continue"; $out = & powershell -NoProfile -ExecutionPolicy Bypass -File $script -Target $target 2>&1 | Out-String; $ErrorActionPreference = "Stop"
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path (Join-Path $target ".git"))) { Write-Host "[fail] Demo $d setup failed:`n$out"; exit 1 }
    Push-Location $target
    $ErrorActionPreference = "Continue"; $t = (python -m unittest discover -s tests 2>&1 | Out-String); $ErrorActionPreference = "Stop"
    $clean = [string]::IsNullOrWhiteSpace((git status --porcelain | Out-String))
    $ruleOk = $true
    if ($d -eq "4") { $ErrorActionPreference = "Continue"; python .claude/check_rules.py 2>&1 | Out-Null; $ruleOk = ($LASTEXITCODE -eq 0); $ErrorActionPreference = "Stop" }
    if ($t -match "Ran 7 tests" -and $t -match "OK" -and $clean -and $ruleOk) { Write-Host "[ ok ] Demo $d ready: $target (7 tests pass, git is clean$(if ($d -eq '4') { ', rule check installed' }))" } else { Write-Host "[fail] Demo $d check:`n$t"; Pop-Location; exit 1 }
    Pop-Location
}
Write-Host "Done. Requests are in $req. Reset a demo from anywhere with: powershell -ExecutionPolicy Bypass -File $Root\reset.ps1 -Demo N"