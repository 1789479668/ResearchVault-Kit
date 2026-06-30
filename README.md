# ResearchVault Kit

ResearchVault Kit is a portable research workflow template that connects:

- an active working drive,
- an archive / RawData drive,
- an Obsidian vault,
- Zotero literature management,
- Codex and Claude Code workflow instructions.

The core rule is simple:

```text
project_id links everything.
```

Example:

```text
project_id: P2026-01
project_slug: P2026-01-PhaseShift
```

## What This Kit Creates

```text
Active project root:
D:\01_ActiveProjects\P2026-01-PhaseShift

Archive project root:
S:\01_Projects\P2026-01-PhaseShift

Obsidian project index:
D:\ResearchVault\01_Projects\P2026-01-PhaseShift\_Project_Index.md

Zotero tag:
project/P2026-01-PhaseShift
```

## Repository Layout

```text
templates/
  ResearchVault/      Obsidian vault starter template
  ActiveProject/      D-drive active project folder template
  ArchiveProject/     S-drive archive project folder template
skills/
  codex/              Codex skill
  claude/             Claude Code skill
scripts/
  init_research_vault.ps1
  new_project.ps1
  new_subproject.ps1
  new_experiment_note.ps1
```

## Quick Start

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\init_research_vault.ps1 `
  -VaultRoot "D:\ResearchVault" `
  -ActiveRoot "D:\01_ActiveProjects" `
  -ArchiveRoot "S:\01_Projects" `
  -CodexSkillsRoot "$env:USERPROFILE\.codex\skills"
```

Create a project:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new_project.ps1 `
  -ProjectId "P2026-01" `
  -ProjectName "PhaseShift" `
  -VaultRoot "D:\ResearchVault" `
  -ActiveRoot "D:\01_ActiveProjects" `
  -ArchiveRoot "S:\01_Projects"
```

Create a subproject:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new_subproject.ps1 `
  -ProjectId "P2026-01" `
  -ProjectName "PhaseShift" `
  -SubprojectId "SP01" `
  -SubprojectName "FiveStepReconstruction" `
  -VaultRoot "D:\ResearchVault"
```

Create an experiment note:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new_experiment_note.ps1 `
  -ProjectId "P2026-01" `
  -ProjectName "PhaseShift" `
  -Topic "5step_test" `
  -SubprojectId "SP01" `
  -VaultRoot "D:\ResearchVault" `
  -ActiveRoot "D:\01_ActiveProjects" `
  -ArchiveRoot "S:\01_Projects"
```

## Obsidian Plugins

Recommended:

- Dataview
- Templater
- Tasks
- Apex Dashboard
- Zotero Integration

## AI Workflow

After installing the Codex skill, you can say:

```text
Use $research-vault-workflow to create a new project P2026-01-PhaseShift.
```

For Claude Code, copy `skills/claude/research-vault-workflow` into:

```text
<vault>/.claude/skills/research-vault-workflow
```

and copy `templates/ResearchVault/CLAUDE.md` to the vault root.
