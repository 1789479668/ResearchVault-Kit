# ResearchVault 使用说明

这是科研项目的 Obsidian 总索引库。实体文件保存在 D/S 盘和 Zotero 中，Obsidian 只负责项目索引、实验批次记录、文献关联、任务和决策。

## 四层分工

- `D:\01_ActiveProjects\`：当前正在处理的项目工作区，保存代码、中间结果、草稿图、当前报告和临时输出。
- `S:\01_Projects\`：原始数据和项目归档区，保存 RawData、最终结果、最终脚本、最终图表和完结项目快照。
- `D:\ResearchVault\`：Obsidian 索引层，保存项目主页、实验批次笔记、结果索引、决策、任务和文献笔记。
- Zotero：文献源，保存 PDF、题录、批注、citekey 和项目标签。

四层之间使用同一个 `project_id` 关联，例如 `P2024-01`。

## 推荐目录

- `00_Home/`：总览页
- `01_Projects/`：项目主页，每个项目一个文件夹
- `02_Experiments/`：实验、仿真和处理批次笔记，每批 RawData 或 simulation run 一篇笔记
- `03_Ideas/`：想法和假设
- `06_Literature/`：文献笔记
- `09_Templates/`：笔记模板
- `98_Temp/`：临时笔记和短期缓存，可定期清理
- `99_Archive/`：过期笔记

根目录编号必须唯一。新增一级目录时先检查现有编号，不要复用已有编号。

## 路径对应

- SSD 工作项目：`D:\01_ActiveProjects\PYYYY-NN-ProjectName`
- HDD 完整归档：`S:\01_Projects\PYYYY-NN-ProjectName`
- Obsidian 项目页：`D:\ResearchVault\01_Projects\PYYYY-NN-ProjectName\_Project_Index.md`
- Obsidian 子项目页：`D:\ResearchVault\01_Projects\PYYYY-NN-ProjectName\Subprojects\SPNN_SubprojectName.md`
- Zotero 项目标签：`project/PYYYY-NN-ProjectName`

## 项目层级

- Project：长期研究项目或研究方向，例如 `P2026-01-PhaseShift`。
- Subproject：项目内的阶段目标、任务包、实验路线或论文图表任务，例如 `SP01_五步相移算法复现`。
- Experiment / Run：某一次 RawData、仿真或处理批次，记录在 `02_Experiments/`。

判断规则：

- 一两个动作能完成的事情，写入项目 `Tasks.md`。
- 需要多天、多批数据、多篇文献或多个结果的任务，建立 Subproject。
- 每批数据或仿真 run 仍然只建一篇 `02_Experiments` 批次笔记，并用 `subprojects` 字段关联到子项目。

## 维护入口

- 日常操作台：`dashboard.md`
- 自动总览页：`00_Home/Dashboard.md`
- 工作流手册：`00_Home/ResearchVault_工作流手册.md`
- Codex 技能：`research-vault-workflow`

后续可以直接让 Codex 使用 `$research-vault-workflow` 创建或维护项目、子项目、实验批次、文献关联和归档状态。

## 低维护规则

1. 新实验只记录“批次”，不记录每个小文件。
2. RawData 本体以 `S:\01_Projects\<项目>\01_raw_data\` 为准，只进不改。
3. D 盘项目中只放工作副本、处理中间结果、脚本、草稿图和当前输出。
4. 每批 RawData 或 simulation run 只对应一篇 `02_Experiments` 批次笔记，用 `type` 区分 `experiment` 和 `simulation`。
5. 项目主页是控制台，通过 Dataview 汇总实验、仿真、结果、任务和相关文献。
6. 子项目页是任务包控制台，通过 Dataview 汇总关联实验和文献。
7. `RawData.md` 只作为原始数据汇总页，不手动维护每个小文件。
8. 只有数据可用性变化、用于最终结果、重要决策或归档时，才更新 Obsidian。
