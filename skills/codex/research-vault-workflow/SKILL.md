---
name: research-vault-workflow
description: Manage D:\ResearchVault with its D/S drive and Zotero workflow. Use when creating or maintaining ResearchVault projects, subprojects, experiment/run notes, literature links, dashboard entries, project indexes, RawData/Results/Decisions/Tasks pages, or archive-ready project records.
---

# Research Vault Workflow

Use this skill for `D:\ResearchVault`. The vault is an index layer; do not copy large data into Obsidian.

## Core Model

- `D:\01_ActiveProjects\` = active working copy: code, processed data, drafts, current outputs.
- `S:\01_Projects\` = source/archive copy: RawData, final results, final scripts, final figures, completed snapshots.
- `D:\ResearchVault\` = Obsidian index: projects, subprojects, experiment/run notes, decisions, tasks, literature notes.
- Zotero = literature source: PDFs, metadata, annotations, citekeys, project tags.
- Use `project_id` as the join key, e.g. `P2024-01`.
- Use `project_slug` for folder names, e.g. `P2026-01-PhaseShift`.
- Use `subproject_id` inside a project, e.g. `SP01`.

## Before Editing

1. Read `D:\ResearchVault\AGENTS.md`.
2. Read `D:\ResearchVault\README.md`.
3. For user-facing workflow details, read `D:\ResearchVault\00_Home\ResearchVault_工作流手册.md` if it exists.
4. Inspect existing project folders before creating new ones.
5. Keep root numbered directories unique; do not add new top-level directories unless explicitly needed.

## Create A Project

When asked to create a project:

1. Determine `project_id`, `project_slug`, and `project_name`.
2. Create or verify:
   - `D:\01_ActiveProjects\<project_slug>\`
   - `S:\01_Projects\<project_slug>\`
   - `D:\ResearchVault\01_Projects\<project_slug>\`
3. Use the existing active/archive folder skeleton if present. Do not overwrite existing data.
4. Create `_Project_Index.md` from `D:\ResearchVault\09_Templates\Project_Index_Template.md`.
5. Create project support pages if missing: `RawData.md`, `Results.md`, `Decisions.md`, `Tasks.md`.
6. Create `Subprojects\`.
7. Replace all placeholders consistently:
   - `PYYYY-NN`
   - `ProjectName`
   - `PYYYY-NN-ProjectName`
8. Ensure Dataview queries use `project_id`.

## Create A Subproject

When asked to create a subproject:

1. Place it under `D:\ResearchVault\01_Projects\<project_slug>\Subprojects\`.
2. Use `D:\ResearchVault\09_Templates\Subproject_Template.md`.
3. Name file as `SPNN_SubprojectName.md`.
4. Fill:
   - `type: subproject`
   - `project_id`
   - `project_slug`
   - `subproject_id`
   - `subproject_name`
   - `status`, `stage`, `priority`, `next_action`
5. Do not create top-level subproject folders.

## Create An Experiment Or Run Note

For a new RawData, simulation, or processing run:

1. Create the note in `D:\ResearchVault\02_Experiments\` or a project subfolder there.
2. Use `D:\ResearchVault\09_Templates\Experiment_Template.md`.
3. Set:
   - `type: experiment` for real RawData
   - `type: simulation` for simulation or processing runs
   - `project_id`
   - `subprojects: [SPNN]` when applicable
   - `status` and `sync_status`
   - `raw_path` under `S:\01_Projects\<project_slug>\01_raw_data\...`
   - `work_path` under `D:\01_ActiveProjects\<project_slug>\02_processed_data\...`
   - `script_path`, `result_path`, `figure_path`
4. Keep the note batch-level. Do not list every small file.
5. Use status vocabulary: `raw`, `working`, `usable`, `bad`, `final`, `archived`.
6. Use sync vocabulary: `s_only`, `d_working`, `needs_sync`, `synced`.
7. Keep the sync checklist in the note and update it when results are validated or archived.

## Create Or Link Literature

For literature notes:

1. Use existing Zotero workflow skills when extracting PDF metadata or annotations.
2. Write notes to `D:\ResearchVault\06_Literature\Papers\`.
3. Ensure frontmatter includes:
   - `projects: [project_id]`
   - `project_id`
   - `subprojects: [SPNN]` when applicable
   - `citekey`, `zotero_key`, `zotero_tags`
4. Do not copy Zotero PDFs into project folders unless the user explicitly asks.

## Maintain Dashboard

- `D:\ResearchVault\dashboard.md` is the Apex Dashboard daily operating surface.
- `D:\ResearchVault\00_Home\Dashboard.md` is the Dataview auto-summary page.
- Keep `dashboard.md` short: today tasks, active project cards, data cards, literature cards.
- Put durable project state in project pages, not in dashboard cards.

## Archive Or Stage Completion

When a project or subproject reaches a stable stage:

1. Verify RawData is on `S:\01_Projects\<project_slug>\01_raw_data`.
2. Verify final scripts/results/figures are copied or synchronized to `S:\01_Projects\<project_slug>\`.
3. Update project/subproject status and stage.
4. Update `Results.md` and `Decisions.md` if the stage produced durable results or choices.
5. Mark experiment statuses as `final` or `archived` when appropriate.

## Validation

After changes:

- Check root directory numbering has no duplicates.
- Search for stale placeholders like `PYYYY-NN`, `ProjectName`, and wrong paths when creating real pages.
- Confirm Dataview queries use `project_id`, not old `project`.
- Confirm new subproject links use `subprojects: [SPNN]`.
- Confirm experiment/run notes include `sync_status` and the sync checklist.
- Report files changed and any follow-up required.
