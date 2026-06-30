# AGENTS.md

这是我的 Zotero + Obsidian + D/S 盘科研索引库，根目录为 `D:\ResearchVault`。

## 工作范围

- `D:\01_ActiveProjects\` 负责当前项目工作副本、处理中间结果、脚本和草稿输出。
- `S:\01_Projects\` 负责 RawData、最终结果和完结项目归档。
- Zotero 负责保存原始 PDF、题录、批注、全文缓存、citekey 和项目标签。
- Obsidian Vault 负责保存结构化论文笔记、实验批次笔记、项目索引、任务、决策和专题综述。
- Codex 默认把本目录中的项目、实验、文献问题当作 Vault 检索或维护任务处理。
- 维护 ResearchVault 时优先使用本地 Codex skill `$research-vault-workflow`；需要详细流程时读取 `00_Home/ResearchVault_工作流手册.md`。

## 统一关联键

- 所有项目、实验、仿真、结果和文献关联都优先使用 `project_id`，格式如 `P2024-01`。
- 子项目使用 `subproject_id`，格式如 `SP01`，并通过 `subprojects: [SP01]` 关联实验和文献。
- 项目实体文件夹使用 `PYYYY-NN-ProjectName`。
- Zotero 项目标签使用 `project/PYYYY-NN-ProjectName`。
- 不要用标题相似度替代 `project_id` 关联。

## 目录约定

- `06_Literature/Papers/`：单篇论文精读笔记，优先作为检索证据。
- `06_Literature/Concepts/`：概念卡片和术语解释。
- `06_Literature/Reviews/`：专题综述、比较表和研究脉络总结。
- `06_Literature/Zotero/`：Zotero 导出文件、插件说明和文献源记录。
- `06_Literature/Logs/`：Codex 处理日志、临时索引和维护记录。
- `09_Templates/Literature/`：论文精读模板和后续可复用模板。
- `98_Temp/`：临时笔记和短期缓存，可清理，不放长期证据。
- Zotero 批量处理日志优先写到对应分类目录下的 `_ProcessLog_进度记录.md`。
- `01_Projects/<项目>/`：项目主页和项目级任务、结果、决策索引。
- `01_Projects/<项目>/Subprojects/`：项目内子项目页，每个子项目是一个任务包。
- `02_Experiments/`：实验、仿真和处理批次笔记，每批 RawData 或 simulation run 一篇。

根目录编号必须唯一；新增一级目录前先检查现有编号，不要复用已有编号。

## 检索规则

1. 回答 Vault 中的论文问题时，先读取 `06_Literature` 下的索引页：
   - `06_Literature/文献索引.md`
   - `06_Literature/研究主题索引.md`
   - `06_Literature/研究方法索引.md`
   - `06_Literature/字段补全检查.md`
2. 索引页缺失时直接跳过，不报错。
3. 再用 `rg` 搜索 `D:\ResearchVault\06_Literature`，同时搜索中文关键词、英文关键词、方法名、论文标题和常见别名。
4. 回答必须优先基于 `06_Literature/Papers/` 中真实存在的笔记内容。
5. 不要把外部知识、模型常识或未读 PDF 内容当作 Vault 证据。
6. 如果 Vault 证据不足，明确写出：`Vault 中未找到足够依据`。
7. 引用本地笔记时给出文件路径；引用 Zotero PDF 时保留 `zotero://` 链接。

## 写入规则

- 除非用户明确要求，不要修改既有笔记。
- 新建论文笔记时优先写入 `06_Literature/Papers/` 或其分类子目录。
- 新建综述时写入 `06_Literature/Reviews/`。
- 新建概念卡片时写入 `06_Literature/Concepts/` 或用户指定目录。
- 新建子项目时写入 `01_Projects/<项目>/Subprojects/`，不要在根目录新建子项目目录。
- 新建实验、仿真或处理批次笔记时写入 `02_Experiments/` 或按项目分组的子目录，并用 `type` 区分 `experiment`、`simulation` 等类型。
- Obsidian 只记录路径、状态和决策，不复制 D/S 盘实体数据。
- 不要移动或重命名用户已有的项目、实验和想法目录。

## 论文笔记风格

面向光学、干涉测量、Matlab 和工程实现方向，论文笔记应优先提取：

- 研究问题
- 系统结构或实验装置
- 核心物理原理
- 关键公式与变量含义
- 算法流程
- 仿真或实验条件
- 主要结果
- 误差来源与局限
- 对我当前研究或代码实现的启发
- 可被后续检索的问题

避免把作者单位、基金号、投稿信息、邮编、邮箱等写入分析字段。
