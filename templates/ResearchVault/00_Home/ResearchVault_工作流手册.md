# ResearchVault 工作流手册

这份手册用于日常维护 `D:\ResearchVault`，并说明它如何连接 D 盘工作区、S 盘归档区和 Zotero。

## 核心原则

```text
project_id 串起所有内容。
```

示例：

```text
project_id: P2026-01
project_slug: P2026-01-PhaseShift
```

对应关系：

```text
D:\01_ActiveProjects\P2026-01-PhaseShift
S:\01_Projects\P2026-01-PhaseShift
D:\ResearchVault\01_Projects\P2026-01-PhaseShift\_Project_Index.md
Zotero tag: project/P2026-01-PhaseShift
```

## 三层结构

```text
Project
= 长期研究项目或研究方向

Subproject
= 项目内的任务包、阶段目标、实验路线或论文图表任务

Experiment / Run
= 一次 RawData、仿真或处理批次
```

## 新建项目

1. 确定编号：

```text
project_id: P2026-01
project_slug: P2026-01-PhaseShift
project_name: PhaseShift
```

2. 建立三处对应目录：

```text
D:\01_ActiveProjects\P2026-01-PhaseShift
S:\01_Projects\P2026-01-PhaseShift
D:\ResearchVault\01_Projects\P2026-01-PhaseShift
```

3. 在 Obsidian 项目目录中创建：

```text
_Project_Index.md
RawData.md
Results.md
Decisions.md
Tasks.md
Subprojects\
```

4. `_Project_Index.md` 使用：

```text
D:\ResearchVault\09_Templates\Project_Index_Template.md
```

## 新建子项目

当一个任务需要多天、多批数据、多篇文献或多个结果时，建子项目。

路径：

```text
D:\ResearchVault\01_Projects\P2026-01-PhaseShift\Subprojects\SP01_五步相移算法复现.md
```

使用模板：

```text
D:\ResearchVault\09_Templates\Subproject_Template.md
```

关键字段：

```yaml
type: subproject
project_id: P2026-01
project_slug: P2026-01-PhaseShift
subproject_id: SP01
subproject_name: 五步相移算法复现
status: active
stage: implementation
priority: high
```

## 新建实验或处理批次

RawData 放 S 盘：

```text
S:\01_Projects\P2026-01-PhaseShift\01_raw_data\20260701_5step_test
```

Obsidian 批次笔记放：

```text
D:\ResearchVault\02_Experiments\20260701_P2026-01_5step_test.md
```

使用模板：

```text
D:\ResearchVault\09_Templates\Experiment_Template.md
```

关键字段：

```yaml
type: experiment
project_id: P2026-01
project_slug: P2026-01-PhaseShift
subprojects:
  - SP01
date: 2026-07-01
status: raw
purpose: 五步相移采集测试
raw_path: S:\01_Projects\P2026-01-PhaseShift\01_raw_data\20260701_5step_test
work_path: D:\01_ActiveProjects\P2026-01-PhaseShift\02_processed_data\20260701_5step_test
script_path: D:\01_ActiveProjects\P2026-01-PhaseShift\05_scripts\process
result_path: D:\01_ActiveProjects\P2026-01-PhaseShift\03_results\20260701_5step_test
figure_path: D:\01_ActiveProjects\P2026-01-PhaseShift\04_figures\draft
```

状态词：

```text
raw       刚存入，没检查
working   正在处理
usable    看过，可用
bad       不建议用
final     最终采用
archived  已归档
```

同步状态：

```text
s_only       只有 S 盘 RawData
d_working    D 盘已有处理工作区
needs_sync   D 盘有新结果，尚未同步回 S 盘
synced       最终结果已同步回 S 盘
```

每篇实验或处理批次笔记都有“同步检查” checklist。处理结束后先把 `sync_status` 改为 `needs_sync`，完成归档同步后再改为 `synced`。

## 处理数据

工作数据和脚本放 D 盘：

```text
D:\01_ActiveProjects\P2026-01-PhaseShift\02_processed_data
D:\01_ActiveProjects\P2026-01-PhaseShift\05_scripts
```

最终确认的结果同步到 S 盘：

```text
S:\01_Projects\P2026-01-PhaseShift\03_results
S:\01_Projects\P2026-01-PhaseShift\04_figures\final
S:\01_Projects\P2026-01-PhaseShift\05_scripts
```

## 管理文献

Zotero 中打标签：

```text
project/P2026-01-PhaseShift
topic/phase-shifting
method/polarization-phase-shifting
```

文献笔记放：

```text
D:\ResearchVault\06_Literature\Papers
```

关键字段：

```yaml
type: literature-note
projects:
  - P2026-01
project_id: P2026-01
subprojects:
  - SP01
citekey:
zotero_key:
zotero_tags:
  - project/P2026-01-PhaseShift
```

## Dashboard 使用

`dashboard.md` 是 Apex Dashboard 插件首页，适合作为每天打开的操作台。

建议列：

```text
Inbox       临时想法和待整理材料
Today       今天真正要做的 3-5 件事
Projects    活跃项目入口
Data        最近 RawData、待处理数据、待归档结果
Literature  正在读、待读、待生成笔记的论文
```

`00_Home/Dashboard.md` 是 Dataview 自动汇总页，不替代 `dashboard.md`。

## 日常维护节奏

1. 打开 `dashboard.md`。
2. 看 Today 和 Projects。
3. 进入项目主页 `_Project_Index.md`。
4. 根据需要进入 Subproject。
5. 新数据先放 S 盘 RawData。
6. 为该批数据创建 `02_Experiments` 笔记。
7. 在 D 盘处理数据。
8. 可用结果写入 `Results.md`。
9. 重要选择写入 `Decisions.md`。
10. 文献进 Zotero，精读笔记进 `06_Literature/Papers`。
11. 阶段结束后同步最终成果到 S 盘。

## 可以直接让 Codex 做的事

```text
请为 P2026-01-PhaseShift 创建一个新项目骨架。
```

```text
请在 P2026-01-PhaseShift 下创建 SP01 五步相移算法复现子项目。
```

```text
请为 S:\01_Projects\P2026-01-PhaseShift\01_raw_data\20260701_5step_test 创建实验批次笔记，并关联 SP01。
```

```text
请把这篇 Zotero 论文生成理工科精读笔记，并关联 project_id: P2026-01 和 subproject_id: SP01。
```

```text
请检查 P2026-01 的项目、子项目、实验、文献是否有断链或缺字段。
```
