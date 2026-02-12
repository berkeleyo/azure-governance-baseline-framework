<#
.SYNOPSIS
  Restore tags from backup (scaffold).

.PARAMETER BackupPath
  Path to tag-backup.json

.PARAMETER Apply
  Execute restore. Without -Apply, prints plan.

.NOTES
  No secrets.
#>

param(
  [string]$BackupPath = "..\out\tag-backup.json",
  [switch]$Apply
)

$ErrorActionPreference = "Stop"
if (-not (Test-Path $BackupPath)) { throw "Backup not found: $BackupPath" }

$backup = Get-Content $BackupPath -Raw | ConvertFrom-Json

Write-Host "Loaded backup entries: $($backup.Count)" -ForegroundColor Cyan

Write-Host "Plan:" -ForegroundColor Yellow
foreach ($b in $backup) {
  Write-Host ("- Would restore tags for {0} ({1})" -f $b.name, $b.type)
}

if (-not $Apply) {
  Write-Host "`nDry run only. Re-run with -Apply to execute." -ForegroundColor Yellow
  exit 0
}

Write-Host "`nApply mode selected. Implement restore logic here." -ForegroundColor Green
throw "Scaffold only: implement environment-specific restore logic."
