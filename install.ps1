param(
  [string]$InstallDir = $(Join-Path $env:LOCALAPPDATA 'mean\bin'),
  [switch]$NoPathUpdate
)

$ErrorActionPreference = 'Stop'

$SourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

Copy-Item (Join-Path $SourceDir 'mean.py') $InstallDir -Force
Copy-Item (Join-Path $SourceDir 'engAraDictionary.sql') $InstallDir -Force

@'
@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
py -3 "%SCRIPT_DIR%mean.py" %*
if not errorlevel 1 exit /b 0
python "%SCRIPT_DIR%mean.py" %*
'@ | Set-Content -Encoding ASCII -NoNewline (Join-Path $InstallDir 'mean.cmd')

if (-not $NoPathUpdate) {
  $currentPath = [Environment]::GetEnvironmentVariable('Path', 'User')
  $parts = @()
  if ($currentPath) {
    $parts = $currentPath -split ';' | Where-Object { $_ }
  }
  if ($parts -notcontains $InstallDir) {
    $newPath = ($parts + $InstallDir) -join ';'
    [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
  }
}

Write-Host "Installed mean to $InstallDir"
Write-Host "Open a new terminal to use: mean hello"
