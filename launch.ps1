# ============================================================
#  Orion Ultra-Realism 26.1 — Launcher
#  Kills stale Prism/Java processes, then launches the instance.
#  Usage:  .\launch.ps1
#          .\launch.ps1 -Instance "Orion 26.1 EXP"
# ============================================================
param([string]$Instance = "Orion 26.1")

# Prism misbehaves if an old window is already open (QLocalSocket error)
Get-Process prismlauncher -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

& "$env:LOCALAPPDATA\Programs\PrismLauncher\prismlauncher.exe" -l $Instance
Write-Host "Launching '$Instance'... first load may take 2-3 minutes (shader compile)." -ForegroundColor Cyan
