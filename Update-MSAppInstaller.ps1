<# 
.SYNOPSIS
Ensures WinGet (Microsoft App Installer) is fully up to date.

.DESCRIPTION
Updates Microsoft App Installer to avoid WinGet / Microsoft Store
errors during application installation.

.NOTES
Author: TH
Status: In development
#>

#Requires -RunAsAdministrator
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Write-Output "Ensuring WinGet is available..."

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "WinGet is not installed or not registered on this system."
}

Write-Output "Updating Microsoft App Installer (WinGet)..."

# Trigger App Installer update explicitly
winget upgrade `
    --id Microsoft.AppInstaller `
    --source msstore `
    --silent `
    --accept-source-agreements `
    --accept-package-agreements `
    --disable-interactivity

Write-Output "Waiting for App Installer registration to complete..."
Start-Sleep -Seconds 10

# Re-check WinGet after update
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw "WinGet is still unavailable after App Installer update."
}

Write-Output "WinGet is ready."
