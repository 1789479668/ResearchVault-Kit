param(
  [Parameter(Mandatory=$true)][string]$ProjectId,
  [Parameter(Mandatory=$true)][string]$ProjectName,
  [Parameter(Mandatory=$true)][string]$SubprojectId,
  [Parameter(Mandatory=$true)][string]$SubprojectName,
  [Parameter(Mandatory=$true)][string]$VaultRoot
)

$ErrorActionPreference = "Stop"
$ProjectSlug = "$ProjectId-$ProjectName"
$SubDir = Join-Path $VaultRoot "01_Projects\$ProjectSlug\Subprojects"
New-Item -ItemType Directory -Force -Path $SubDir | Out-Null

$template = Get-Content -LiteralPath (Join-Path $VaultRoot "09_Templates\Subproject_Template.md") -Raw -Encoding UTF8
$text = $template.Replace("PYYYY-NN-ProjectName", $ProjectSlug).Replace("PYYYY-NN", $ProjectId).Replace("ProjectName", $ProjectName).Replace("SP01", $SubprojectId).Replace("SubprojectName", $SubprojectName)
$out = Join-Path $SubDir "$SubprojectId`_$SubprojectName.md"
Set-Content -LiteralPath $out -Value $text -Encoding UTF8
Write-Host "Created subproject note $out"

