# 原始数据

这里保存本项目的原始实验数据。采用低维护方式：每次实验只建立一个批次文件夹，文件夹名固定为：

```text
YYYYMMDD_ExperimentTopic
```

推荐批次结构：

```text
YYYYMMDD_ExperimentTopic/
├─ README.md
├─ exp_log/
├─ raw/
├─ photos/
└─ metadata/
```

含义：

- `exp_log/`：当天实验 PPT 记录
- `raw/`：设备导出的原始数据，尽量原样保存
- `photos/`：光路、样品、设备界面截图
- `metadata/`：参数表、设备配置、导出设置、补充说明

只记录“这一批数据”，不要记录每个小文件。每批重要 RawData 在 Obsidian 中建立一篇实验笔记。