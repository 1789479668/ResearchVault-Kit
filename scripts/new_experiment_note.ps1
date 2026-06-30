param(
  [Parameter(Mandatory=$true)][string]$ProjectId,
  [Parameter(Mandatory=$true)][string]$ProjectName,
  [Parameter(Mandatory=$true)][string]$Topic,
  [Parameter(Mandatory=$true)][string]$VaultRoot,
  [Parameter(Mandatory=$true)][string]$ActiveRoot,
  [Parameter(Mandatory=$true)][string]$ArchiveRoot,
  [string]$SubprojectId = "",
  [string]$Date = (Get-Date -Format "yyyy-MM-dd")
)

$ErrorActionPreference = "Stop"
$ProjectSlug = "$ProjectId-$ProjectName"
$DateCompact = $Date.Replace("-", "")
$Batch = "$DateCompact`_$Topic"
$ExperimentDir = Join-Path $VaultRoot "02_Experiments"
New-Item -ItemType Directory -Force -Path $ExperimentDir | Out-Null

$template = Get-Content -LiteralPath (Join-Path $VaultRoot "09_Templates\Experiment_Template.md") -Raw -Encoding UTF8
$text = $template.Replace("PYYYY-NN-ProjectName", $ProjectSlug).Replace("PYYYY-NN", $ProjectId).Replace("ProjectName", $ProjectName).Replace("YYYY-MM-DD", $Date).Replace("YYYYMMDD_ExperimentTopic", $Batch).Replace("ExperimentTopic", $Topic)

if ($SubprojectId) {
  $text = $text.Replace("subprojects: []", "subprojects:`n  - $SubprojectId")
}

$out = Join-Path $ExperimentDir "$DateCompact`_$ProjectId`_$Topic.md"
Set-Content -LiteralPath $out -Value $text -Encoding UTF8
Write-Host "Created experiment note $out"

