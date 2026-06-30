---
type: project
project_id: PYYYY-NN
project_name: ProjectName
project_slug: PYYYY-NN-ProjectName
status: active
stage: planning
start_date: YYYY-MM-DD
archive_date:
ssd_path: D:\01_ActiveProjects\PYYYY-NN-ProjectName
hdd_path: S:\01_Projects\PYYYY-NN-ProjectName
raw_data_root: S:\01_Projects\PYYYY-NN-ProjectName\01_raw_data
work_data_root: D:\01_ActiveProjects\PYYYY-NN-ProjectName\02_processed_data
script_root: D:\01_ActiveProjects\PYYYY-NN-ProjectName\05_scripts
result_root: D:\01_ActiveProjects\PYYYY-NN-ProjectName\03_results
figure_root: D:\01_ActiveProjects\PYYYY-NN-ProjectName\04_figures
zotero_tag: project/PYYYY-NN-ProjectName
next_action:
---

# PYYYY-NN ProjectName

## 项目目标

在这里写清楚这个项目要解决什么问题、最终希望得到什么结果。

## 当前状态

- 状态：active
- 阶段：planning
- 下一步：
- 当前阻塞：

## 文件位置

- SSD 工作项目：`D:\01_ActiveProjects\PYYYY-NN-ProjectName`
- HDD 完整归档：`S:\01_Projects\PYYYY-NN-ProjectName`
- 原始数据：`S:\01_Projects\PYYYY-NN-ProjectName\01_raw_data`
- 处理数据：`D:\01_ActiveProjects\PYYYY-NN-ProjectName\02_processed_data`
- 脚本目录：`D:\01_ActiveProjects\PYYYY-NN-ProjectName\05_scripts`
- 结果目录：`D:\01_ActiveProjects\PYYYY-NN-ProjectName\03_results`
- Zotero 标签：`project/PYYYY-NN-ProjectName`

## 子项目

```dataview
TABLE subproject_id AS "编号", subproject_name AS "子项目", status AS "状态", stage AS "阶段", priority AS "优先级", next_action AS "下一步"
FROM "01_Projects/PYYYY-NN-ProjectName/Subprojects"
WHERE type = "subproject" AND project_id = "PYYYY-NN"
SORT subproject_id ASC
```

## 原始数据 / 实验记录

```dataview
TABLE date AS "日期", subprojects AS "子项目", status AS "状态", purpose AS "做了什么", raw_path AS "RawData", work_path AS "工作数据"
FROM "02_Experiments"
WHERE type = "experiment" AND project_id = "PYYYY-NN"
SORT date ASC
```

## 仿真 / 处理记录

```dataview
TABLE date AS "日期", software AS "软件", status AS "状态", purpose AS "目的"
FROM "02_Experiments"
WHERE type = "simulation" AND project_id = "PYYYY-NN"
SORT date ASC
```

## 待同步批次

```dataview
TABLE date AS "日期", subprojects AS "子项目", status AS "状态", sync_status AS "同步状态", purpose AS "内容", result_path AS "D盘结果"
FROM "02_Experiments"
WHERE project_id = "PYYYY-NN" AND sync_status = "needs_sync"
SORT date DESC
```

## 相关文献

```dataview
TABLE year AS "年份", theme AS "主题", methodology AS "方法", key_finding AS "关键结论"
FROM "06_Literature/Papers"
WHERE contains(projects, "PYYYY-NN") OR project_id = "PYYYY-NN"
SORT year DESC
```

## 项目任务

```dataview
TASK
FROM "01_Projects/PYYYY-NN-ProjectName" OR "01_Projects/PYYYY-NN-ProjectName/Subprojects" OR "02_Experiments"
WHERE !completed
WHERE contains(text, "PYYYY-NN") OR project_id = "PYYYY-NN"
```

## 主要结果

- 

## 主要图片

- 

## 关键决策

- 

## 待解决问题

- [ ] 

## 下一步任务

- [ ] 
