
# =================================
#          RILO TWEAKS
#       ULTIMATE PERFORMANCE
# =================================

$ErrorActionPreference = "Stop"

Write-Host "==========================" -ForegroundColor Cyan
Write-Host "       RILO TWEAKS        " -ForegroundColor Cyan
Write-Host "==========================" -ForegroundColor Cyan

# Creer le profil
$output = powercfg /duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 | Out-String

# Recuperer le GUID
$guid = [regex]::Match(
    $output,
    '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}'
).Value

if (!$guid) {
    throw "Impossible de creer le profil."
}

# Renommer le profil
powercfg /changename $guid "RILO TWEAKS"

# CPU maximum sur secteur
powercfg /setacvalueindex $guid SUB_PROCESSOR PROCTHROTTLEMAX 100

# Activer le profil
powercfg /setactive $guid

Write-Host ""
Write-Host "RILO TWEAKS ACTIVE !" -ForegroundColor Green
Write-Host "Profil : $guid"
