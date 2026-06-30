# ResearchVault Kit

中文 | [English](#english)

ResearchVault Kit 是一套可移植的科研工作流模板，用来连接：

- 当前工作盘；
- 原始数据 / 归档盘；
- Obsidian 索引库；
- Zotero 文献管理；
- Codex 与 Claude Code 的工作流规则。

核心规则很简单：

```text
project_id 串起所有内容。
```

示例：

```text
project_id: P2026-01
project_slug: P2026-01-PhaseShift
```

## 它会创建什么

```text
当前工作项目：
D:\01_ActiveProjects\P2026-01-PhaseShift

归档 / RawData 项目：
S:\01_Projects\P2026-01-PhaseShift

Obsidian 项目主页：
D:\ResearchVault\01_Projects\P2026-01-PhaseShift\_Project_Index.md

Zotero 标签：
project/P2026-01-PhaseShift
```

## 仓库结构

```text
templates/
  ResearchVault/      Obsidian vault 起始模板
  ActiveProject/      D 盘当前工作项目模板
  ArchiveProject/     S 盘归档项目模板
skills/
  codex/              Codex skill
  claude/             Claude Code skill
scripts/
  init_research_vault.ps1
  new_project.ps1
  new_subproject.ps1
  new_experiment_note.ps1
```

## 快速开始

初始化 ResearchVault：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\init_research_vault.ps1 `
  -VaultRoot "D:\ResearchVault" `
  -ActiveRoot "D:\01_ActiveProjects" `
  -ArchiveRoot "S:\01_Projects" `
  -CodexSkillsRoot "$env:USERPROFILE\.codex\skills"
```

创建项目：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new_project.ps1 `
  -ProjectId "P2026-01" `
  -ProjectName "PhaseShift" `
  -VaultRoot "D:\ResearchVault" `
  -ActiveRoot "D:\01_ActiveProjects" `
  -ArchiveRoot "S:\01_Projects"
```

创建子项目：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\new_subproject.ps1 `
  -ProjectId "P2026-01" `
  -ProjectName "PhaseShift" `
  -SubprojectId "SP01" `
  -SubprojectName "FiveStepReconstruction" `
  -VaultRoot "D:\ResearchVault"
```

创建实验 / 处理批次笔记：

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

## 推荐 Obsidian 插件

- Dataview
- Templater
- Tasks
- Apex Dashboard
- Zotero Integration

## 数据同步策略

这套模板不追求 D/S 两盘实时镜像，而是用实验笔记中的 `status` 和 `sync_status` 维护每批数据的状态。

推荐状态：

```text
status: raw | working | usable | bad | final | archived
sync_status: s_only | d_working | needs_sync | synced
```

每篇实验 / 处理批次笔记都包含“同步检查” checklist。项目主页会自动汇总 `sync_status = "needs_sync"` 的批次，方便定期归档。

## AI 工作流

安装 Codex skill 后，可以这样使用：

```text
Use $research-vault-workflow to create a new project P2026-01-PhaseShift.
```

Claude Code 用户可以把：

```text
skills/claude/research-vault-workflow
```

复制到：

```text
<vault>/.claude/skills/research-vault-workflow
```

并把：

```text
templates/ResearchVault/CLAUDE.md
```

复制到 vault 根目录。

## 适用场景

这套模板适合需要同时管理以下内容的科研工作：

- 原始数据；
- 数据处理脚本；
- 中间结果和最终结果；
- 项目任务和子项目；
- 实验批次记录；
- Zotero 文献；
- Obsidian 知识索引；
- AI 助手协作维护。

---

## English

[中文](#researchvault-kit) | English

ResearchVault Kit is a portable research workflow template that connects:

- an active working drive;
- an archive / RawData drive;
- an Obsidian index vault;
- Zotero literature management;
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

Archive / RawData project root:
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

Initialize ResearchVault:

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

Create an experiment / run note:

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

## Recommended Obsidian Plugins

- Dataview
- Templater
- Tasks
- Apex Dashboard
- Zotero Integration

## Data Sync Strategy

This kit does not require the active and archive drives to be perfectly mirrored at all times. Instead, each experiment/run note tracks its own state with `status` and `sync_status`.

Recommended values:

```text
status: raw | working | usable | bad | final | archived
sync_status: s_only | d_working | needs_sync | synced
```

Each experiment/run note includes a sync checklist. Project indexes automatically surface notes with `sync_status = "needs_sync"` so archive work can happen in controlled batches.

## AI Workflow

After installing the Codex skill, you can say:

```text
Use $research-vault-workflow to create a new project P2026-01-PhaseShift.
```

For Claude Code, copy:

```text
skills/claude/research-vault-workflow
```

into:

```text
<vault>/.claude/skills/research-vault-workflow
```

and copy:

```text
templates/ResearchVault/CLAUDE.md
```

to the vault root.

## Use Cases

This kit is intended for research workflows that need to manage:

- RawData;
- processing scripts;
- intermediate and final results;
- projects and subprojects;
- experiment/run notes;
- Zotero literature;
- Obsidian knowledge indexes;
- AI-assisted maintenance.
