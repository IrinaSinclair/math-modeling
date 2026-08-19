# math-modeling · 数学建模竞赛助手

一套可独立分发的数学建模竞赛全流程 SOP skill：从赛题分析到可提交论文。

- 覆盖赛事：国赛（CUMCM）/ 华数杯 / 华为杯 / MCM-ICM
- 当前版本：**v0.4.1**（详见 [CHANGELOG.md](CHANGELOG.md)）
- 主文档：**[SKILL.md](SKILL.md)**（执行者照办的操作指南）

## 目录结构

```text
math-modeling/
├── SKILL.md                  # 主文档：执行方式、启动流程、阶段边界
├── CHANGELOG.md              # 全部改动日志（v0.1.0 → v0.4.1）
├── modules/                  # 01 赛题分析 … 09 多角色协作（9 个模块）
├── references/               # norms 共享规范库 + 绘图模板目录/改法
├── scripts/                  # paper_search.py（文献核验）+ render_template.py（绘图模板渲染器）
├── assets/previews/          # 11 张绘图模板预览图
└── templates/guosai/latex/   # 可编译的 CUMCM LaTeX 工程（document.tex + cumcmthesis.cls + texfile/）
```

## 核心能力

- **全流程 SOP**：赛题分析 → 模型选取 → 建模设计 → 编程求解 → 图表生成 → 论文撰写 → 验证验收 → 工具准则（可选多角色协作模式）
- **参考文献真实核验**：search → verify → bib 三级链，DOI 反查权威元数据，禁止编造条目
- **科研绘图模板**：11 个开箱即用 matplotlib 模板（SHAP 组合 / 云雨图 / ROC-CI / 泰勒图 / 和弦图等）
- **图表示意图纪律**：机器体检 → 渲染 1:1 → 九区盘点 → 红队复审 → 自评分卡
- **CUMCM LaTeX 工程**：默认符合 2025 修订稿（不要目录、摘要页起阿拉伯页码、关键词加粗）

## 规范来源标注

- [S] 调研来源（MathModelAgent、领域知识、mcm.edu.cn、GB/T 7714 等）
- [U] 用户提供的资料（2025 修订稿、教师反馈、外部 skill 压缩包等）
- [V] 实际运行验证

所有规范与赛事官方要求冲突时，以官方当年通知为准并在记录中留痕。
