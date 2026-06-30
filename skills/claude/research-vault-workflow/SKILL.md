---
name: research-vault-workflow
description: Manage ResearchVault projects, subprojects, experiments/runs, literature links, dashboard entries, and D/S drive archive workflow.
user_invocable: true
---

Use this skill for a ResearchVault-compatible workspace.

Before editing:

1. Read `README.md`.
2. Read `AGENTS.md` if present.
3. Read `CLAUDE.md` if present.
4. Read `00_Home/ResearchVault_工作流手册.md` if present.

Key rules:

- Use `project_id` as the join key.
- Use `project_slug` as the folder name.
- Use `subproject_id` such as `SP01`.
- Track experiment/run sync with `sync_status`.
- Do not copy large RawData or Zotero PDFs into Obsidian.
- Keep root numbered directories unique.

Create projects under:

```text
01_Projects/<project_slug>/
```

Create subprojects under:

```text
01_Projects/<project_slug>/Subprojects/
```

Create experiments and runs under:

```text
02_Experiments/
```

Create literature notes under:

```text
06_Literature/Papers/
```

When creating notes, use templates in `09_Templates/` and replace placeholders consistently.

Experiment/run notes should keep the sync checklist and use:

```text
status: raw | working | usable | bad | final | archived
sync_status: s_only | d_working | needs_sync | synced
```
