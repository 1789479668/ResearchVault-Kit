# Setup

## 1. Choose Paths

Edit these paths for the target computer:

```text
VaultRoot   = D:\ResearchVault
ActiveRoot  = D:\01_ActiveProjects
ArchiveRoot = S:\01_Projects
```

## 2. Initialize The Vault

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\init_research_vault.ps1 `
  -VaultRoot "D:\ResearchVault" `
  -ActiveRoot "D:\01_ActiveProjects" `
  -ArchiveRoot "S:\01_Projects" `
  -CodexSkillsRoot "$env:USERPROFILE\.codex\skills"
```

## 3. Install Obsidian Plugins

Install these community plugins manually inside Obsidian:

- Dataview
- Templater
- Tasks
- Apex Dashboard
- Zotero Integration

## 4. Configure Zotero

Recommended Zotero setup:

- Better BibTeX installed.
- Project tags like `project/P2026-01-PhaseShift`.
- Topic tags like `topic/phase-shifting`.
- Method tags like `method/polarization-phase-shifting`.

## 5. Use The Workflow

Open `dashboard.md` for daily work.

Open `00_Home/ResearchVault_工作流手册.md` for the detailed operating guide.
