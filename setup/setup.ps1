# dk-opsx setup for Windows

$ErrorActionPreference = "Stop"

Write-Host "Checking openspec CLI..."

if (-not (Get-Command openspec -ErrorAction SilentlyContinue)) {
    Write-Host "WARNING: openspec CLI not found." -ForegroundColor Yellow
    Write-Host "Install: npm install -g openspec"
    exit 1
}

$version = openspec --version 2>$null
Write-Host "Found openspec v$version"

$targetDir = "$env:USERPROFILE\.local\bin"
$scriptDir = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)

if (-not (Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

Copy-Item "$scriptDir\bin\dk-opsx-cli" "$targetDir\dk-opsx-cli" -Force

Write-Host "dk-opsx: setup complete"
