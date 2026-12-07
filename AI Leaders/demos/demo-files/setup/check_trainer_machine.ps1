# Checks the trainer's Windows laptop for everything the demos need. Reads only; changes nothing.
# Usage: powershell -ExecutionPolicy Bypass -File check_trainer_machine.ps1
$fail = 0
function Ok($m) { Write-Host "[ ok ] $m" }
function Bad($m) { Write-Host "[FAIL] $m"; $script:fail = 1 }
function Warn($m) { Write-Host "[warn] $m" }

try { $v = (python --version 2>&1) -replace "Python ", ""; $p = $v.Split("."); if ([int]$p[0] -gt 3 -or ([int]$p[0] -eq 3 -and [int]$p[1] -ge 8)) { Ok "python $v" } else { Bad "python is older than 3.8 ($v)" } } catch { Bad "python not found" }
try { $g = (git --version 2>&1); Ok $g } catch { Bad "git not found" }
try { $c = (claude --version 2>&1 | Select-Object -First 1); Ok "claude $c" } catch { Bad "claude not found on PATH" }
try { $a = (claude auth status 2>&1 | Out-String | ConvertFrom-Json); if ($a.loggedIn) { Ok "claude is signed in" } else { Bad "claude is not signed in. Run claude, then /login" } } catch { Warn "could not read the claude sign-in status. Check it by hand with: claude auth status" }
if ($fail -eq 0) { Write-Host "All required items present." } else { Write-Host "Fix the FAIL lines before class." }
exit $fail
