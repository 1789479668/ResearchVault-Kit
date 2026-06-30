---
type: subproject
project_id: PYYYY-NN
project_name: ProjectName
project_slug: PYYYY-NN-ProjectName
subproject_id: SP01
subproject_name: SubprojectName
status: active
stage: planning
priority: medium
start_date: YYYY-MM-DD
due_date:
ssd_path: D:\01_ActiveProjects\PYYYY-NN-ProjectName
hdd_path: S:\01_Projects\PYYYY-NN-ProjectName
related_rawdata: []
related_experiments: []
related_literature: []
next_action:
---

# SP01 SubprojectName

## 目标

写清楚这个子项目要完成什么，以及完成标准是什么。

## 范围

- 包含：
- 不包含：

## 当前状态

- 状态：active
- 阶段：planning
- 优先级：medium
- 下一步：
- 当前阻塞：

## 文件位置

- SSD 工作项目：`D:\01_ActiveProjects\PYYYY-NN-ProjectName`
- HDD 完整归档：`S:\01_Projects\PYYYY-NN-ProjectName`

## 相关实验 / 数据

```dataview
TABLE date AS "日期", status AS "状态", purpose AS "做了什么", raw_path AS "RawData"
FROM "02_Experiments"
WHERE project_id = "PYYYY-NN" AND contains(subprojects, "SP01")
SORT date DESC
```

## 相关文献

```dataview
TABLE year AS "年份", theme AS "主题", methodology AS "方法", key_finding AS "关键结论"
FROM "06_Literature/Papers"
WHERE contains(projects, "PYYYY-NN") AND contains(subprojects, "SP01")
SORT year DESC
```

## 相关结果

- 

## 决策

- 

## 任务

- [ ] 

