# 科研总览

## 进行中的项目

```dataview
TABLE project_id AS "项目编号", project_name AS "项目名称", status AS "状态", stage AS "阶段", start_date AS "开始日期", next_action AS "下一步"
FROM "01_Projects"
WHERE type = "project" AND status = "active"
SORT start_date DESC
```

## 最近实验

```dataview
TABLE project AS "项目", date AS "日期", status AS "状态", purpose AS "做了什么"
FROM "02_Experiments"
WHERE type = "experiment"
SORT date DESC
LIMIT 10
```

## 未完成任务

```dataview
TASK
FROM "01_Projects" OR "02_Experiments"
WHERE !completed
GROUP BY file.link
```