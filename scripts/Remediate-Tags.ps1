<#
.SYNOPSIS
  Remediate missing tags in a controlled manner (scaffold).

.DESCRIPTION
  - Dry run by default
  - Exports a backup of existing tags before changes
  - Applies only missing tags (does not overwrite existing values unless configured)

.PARAMETER Apply
  Execute changes. Without -Apply, prints plan only.

.NOTES
  No secrets.
#>

param(
  [string]$TagBaselinePath = ".\config\tag-baseline.example.json",
  [string]$OutDir = "..\out",
  [switch]$Apply
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null

$tagBaseline = Get-Content $TagBaselinePath -Raw | ConvertFrom-Json
$required = $tagBaseline.requiredTags

Write-Host "Required tags: $($required -join ', ')" -ForegroundColor Cyan

# TODO: Discover target resources (e.g., from a report or ARG query)
$targets = @(
  @{ subscriptionId="00000000-0000-0000-0000-000000000000"; resourceGroup="rg-example"; name="vm-example-01"; type="Microsoft.Compute/virtualMachines" }
)

# Backup placeholder
$backupPath = Join-Path $OutDir "tag-backup.json"
($targets | ConvertTo-Json -Depth 8) | Out-File $backupPath -Encoding utf8
Write-Host "Wrote backup placeholder to $backupPath" -ForegroundColor Yellow

Write-Host "Plan:" -ForegroundColor Yellow
foreach ($t in $targets) {
  Write-Host ("- Would ensure tags on {0} ({1})" -f $t.name, $t.type)
}

if (-not $Apply) {
  Write-Host "`nDry run only. Re-run with -Apply to execute." -ForegroundColor Yellow
  exit 0
}

Write-Host "`nApply mode selected. Implement tag updates here." -ForegroundColor Green
# TODO: Get-AzResource / Update-AzTag / Set-AzResource -Tag ...

throw "Scaffold only: implement environment-specific remediation logic."
