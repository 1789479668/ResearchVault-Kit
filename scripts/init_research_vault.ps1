param(
  [Parameter(Mandatory=$true)][string]$VaultRoot,
  [Parameter(Mandatory=$true)][string]$ActiveRoot,
  [Parameter(Mandatory=$true)][string]$ArchiveRoot,
  [string]$CodexSkillsRoot = "$env:USERPROFILE\.codex\skills"
)

$ErrorActionPreference = "Stop"
$KitRoot = Split-Path -Parent $PSScriptRoot

function Copy-TemplateDirectory($Source, $Destination) {
  if (-not (Test-Path -LiteralPath $Destination)) {
    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  }
  Get-ChildItem -LiteralPath $Source -Force | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $Destination -Recurse -Force
  }
}

Copy-TemplateDirectory (Join-Path $KitRoot "templates\ResearchVault") $VaultRoot
New-Item -ItemType Directory -Force -Path $ActiveRoot, $ArchiveRoot | Out-Null

$CodexSkillSource = Join-Path $KitRoot "skills\codex\research-vault-workflow"
if (Test-Path -LiteralPath $CodexSkillSource) {
  New-Item -ItemType Directory -Force -Path $CodexSkillsRoot | Out-Null
  Copy-Item -LiteralPath $CodexSkillSource -Destination $CodexSkillsRoot -Recurse -Force
}

$ClaudeSkillSource = Join-Path $KitRoot "skills\claude\research-vault-workflow"
$ClaudeSkillDest = Join-Path $VaultRoot ".claude\skills\research-vault-workflow"
if (Test-Path -LiteralPath $ClaudeSkillSource) {
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $ClaudeSkillDest) | Out-Null
  Copy-Item -LiteralPath $ClaudeSkillSource -Destination $ClaudeSkillDest -Recurse -Force
}

Write-Host "Initialized ResearchVault at $VaultRoot"
Write-Host "Active projects root: $ActiveRoot"
Write-Host "Archive projects root: $ArchiveRoot"
Write-Host "Restart Codex/Claude Code to pick up new skills."
