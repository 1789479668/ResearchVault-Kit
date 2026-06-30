param(
  [Parameter(Mandatory=$true)][string]$ProjectId,
  [Parameter(Mandatory=$true)][string]$ProjectName,
  [Parameter(Mandatory=$true)][string]$VaultRoot,
  [Parameter(Mandatory=$true)][string]$ActiveRoot,
  [Parameter(Mandatory=$true)][string]$ArchiveRoot
)

$ErrorActionPreference = "Stop"
$KitRoot = Split-Path -Parent $PSScriptRoot
$ProjectSlug = "$ProjectId-$ProjectName"

$ActiveProject = Join-Path $ActiveRoot $ProjectSlug
$ArchiveProject = Join-Path $ArchiveRoot $ProjectSlug
$VaultProject = Join-Path $VaultRoot "01_Projects\$ProjectSlug"

if (-not (Test-Path -LiteralPath $ActiveProject)) {
  Copy-Item -LiteralPath (Join-Path $KitRoot "templates\ActiveProject") -Destination $ActiveProject -Recurse
}
if (-not (Test-Path -LiteralPath $ArchiveProject)) {
  Copy-Item -LiteralPath (Join-Path $KitRoot "templates\ArchiveProject") -Destination $ArchiveProject -Recurse
}
New-Item -ItemType Directory -Force -Path $VaultProject, (Join-Path $VaultProject "Subprojects") | Out-Null

$projectTemplate = Get-Content -LiteralPath (Join-Path $VaultRoot "09_Templates\Project_Index_Template.md") -Raw -Encoding UTF8
$projectText = $projectTemplate.Replace("PYYYY-NN-ProjectName", $ProjectSlug).Replace("PYYYY-NN", $ProjectId).Replace("ProjectName", $ProjectName)
Set-Content -LiteralPath (Join-Path $VaultProject "_Project_Index.md") -Value $projectText -Encoding UTF8

foreach ($page in @("RawData.md","Results.md","Decisions.md","Tasks.md")) {
  $templatePath = Join-Path $VaultRoot "01_Projects\PYYYY-NN-ProjectName\$page"
  $outPath = Join-Path $VaultProject $page
  if ((Test-Path -LiteralPath $templatePath) -and -not (Test-Path -LiteralPath $outPath)) {
    $text = Get-Content -LiteralPath $templatePath -Raw -Encoding UTF8
    $text = $text.Replace("PYYYY-NN-ProjectName", $ProjectSlug).Replace("PYYYY-NN", $ProjectId).Replace("ProjectName", $ProjectName)
    Set-Content -LiteralPath $outPath -Value $text -Encoding UTF8
  }
}

Write-Host "Created project $ProjectSlug"

