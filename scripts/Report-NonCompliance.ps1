<#
.SYNOPSIS
  Report naming and tagging non-compliance (scaffold).

.DESCRIPTION
  Uses Azure Resource Graph to export:
  - resources missing required tags
  - resources with names not matching pattern rules

.NOTES
  - Placeholder logic: adapt queries for your standard.
  - No secrets.
#>

param(
  [string]$TagBaselinePath = ".\config\tag-baseline.example.json",
  [string]$NamingRulesPath = ".\config\naming-rules.example.json",
  [string]$OutDir = "..\out"
)

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Path $OutDir -Force | Out-Null

$tagBaseline = Get-Content $TagBaselinePath -Raw | ConvertFrom-Json
$namingRules = Get-Content $NamingRulesPath -Raw | ConvertFrom-Json

Write-Host "Loaded tag baseline: $($tagBaseline.requiredTags.Count) required tag(s)." -ForegroundColor Cyan
Write-Host "Loaded naming rules: $($namingRules.rules.Count) rule(s)." -ForegroundColor Cyan

# Example KQL scaffold (replace with your needs)
$kql = @"
Resources
| project id, name, type, location, resourceGroup, subscriptionId, tags
"@

Write-Host "Querying Resource Graph (scaffold)..." -ForegroundColor Yellow
Write-Host $kql

# TODO: Implement Search-AzGraph / az graph query
# $results = Search-AzGraph -Query $kql -First 5000

# Placeholder outputs
"subscriptionId,resourceGroup,type,name,issue" | Out-File (Join-Path $OutDir "noncompliant-resources.csv") -Encoding utf8
"subscriptionId,resourceGroup,type,name,missingTags" | Out-File (Join-Path $OutDir "noncompliant-tags.csv") -Encoding utf8
"subscriptionId,resourceGroup,type,name,rule,expectedPattern" | Out-File (Join-Path $OutDir "noncompliant-names.csv") -Encoding utf8

Write-Host "Wrote placeholder reports to $OutDir" -ForegroundColor Green
