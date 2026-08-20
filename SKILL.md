---
name: math-modeling
display_name: 数学建模竞赛助手
display_name_en: Math Modeling Competition Assistant
description: >-
  数学建模竞赛全流程辅助 skill：赛题分析、模型选取、建模设计、编程求解、
  图表生成、论文撰写与验证验收。覆盖国赛/华数杯/华为杯/MCM-ICM 等主流赛事。
  触发词：数学建模、国赛、美赛、MCM、ICM、建模论文、数模。
description_zh: 数学建模竞赛全流程助手——从赛题分析到可提交论文
description_en: Full-pipeline math modeling competition assistant, from problem analysis to submittable paper
category: Education
version: 0.4.4
author: Antor & Iris
---

# math-modeling · 数学建模竞赛助手

> **当前状态**：v0.4.4 竞争力强化期。9 个模块 + norms 速查库已齐备；已融入外部四 skill 的差异化设定——参考文献真实核验链（paper-search）、两遍绘图法与高级图表菜单（mma-paper）、示意图工程化纪律与自检闭环（paper-diagram）、绘图质量基线（mathmodel-figure-templates）。本 skill 作为执行者照办的操作指南（SOP）。

> **定位**：一套可独立分发的数学建模竞赛全流程 **SOP 指南**。只把需要做的步骤完整写清楚，执行者照章办事即可；本 skill 不自行运行代码、不探测环境、不依赖特定 harness，也不要求 skill 本身预先具备任何运行环境。
> **原则**：不凭空捏造方法论；所有规范、防错、选型知识必须有据可查（来源标注 [S]/[U]/[V]）；执行者在实际执行中发现本文档与赛事官方要求冲突时，一律以官方当年通知为准并在记录中注明。

---

## 执行方式（SOP 约定）

- 本 skill 是给执行者的**操作指南**：每一步该做什么、产出什么、按什么规则检查，都已写在各模块中；执行者按模块顺序照办即可。
- 执行者开工时，**第 0 步先装载环境（必做）**：运行 `scripts/env_setup.sh`（skill 自带的**环境装载脚本**），它会自动探测并安装论文排版所需的一切——XeLaTeX 工具链、中文字体、ctex/gbt7714 等宏包，把内置国赛 LaTeX 工程复制到工作目录 `latex_project/`，并生成 `ENV_REPORT.md` 环境清单。装载完成后按报告决定排版路径（见 06「论文排版（必做）」、08 决策流程）。
- 执行者不得跳过任何已标为"必做"的步骤，也不得在未写入产出的情况下直接交付。
- 模块中标注 [S] 的条目来自调研、[U] 来自用户资料、[V] 来自实际验证；执行者引用时保持标注。

## 使用方式

本 skill 是**模块化流水线**：总控按阶段顺序调度 `modules/` 下的独立模块，各模块读取上一阶段产出、输出下一阶段所需契约文件。

```text
1. 赛题分析     modules/01_problem_analysis   -> reports/ANALYSIS_REPORT.md
2. 模型选取     modules/02_model_selection    -> 写入 ANALYSIS_REPORT.md
3. 建模设计     modules/03_modeling_design    -> 写入 ANALYSIS_REPORT.md
4. 编程求解     modules/04_coding_solving     -> code/, results/, reports/RESULTS_REPORT.md
5. 图表生成     modules/05_visualization      -> figures/*.pdf
6. 论文撰写     modules/06_paper_writing      -> paper/
7. 验证验收     modules/07_verification       -> reports/VERIFY_REPORT.md
8. 工具准则     modules/08_tools              -> 全程生效的工具调用规范
9. 多角色协作   modules/09_roles_coordination -> 可选增强模式：五角色分工 + 评审迭代循环
```

模块 01-03 可合并为一个"分析与建模"阶段（产出同一份 `ANALYSIS_REPORT.md`），按任务复杂度灵活启用。各模块的输入输出契约见对应模块文件。

## 触发条件

### 应触发

- 用户提出数学建模竞赛题目、要求完成建模任务（"帮我看这道国赛题""完成这个建模"）。
- 用户要求撰写/完善建模论文、做灵敏度分析、模型评价。
- 用户咨询模型选取思路、某类题型的建模方法。

### 不应触发

- 普通数学题答疑（走 academic-tutor）。
- 与数学建模竞赛无关的通用文档排版。

## 启动流程

### Step 0 环境装载（必做）

> 任何 agent 读取本 skill 后，**第一步运行环境装载脚本**，把论文排版所需工具链自动备齐，开箱即用。

1. 运行：`bash scripts/env_setup.sh`（本 skill 自带的脚本；`--check` 只探测不安装）。
2. 脚本会：探测/自动安装 XeLaTeX + latexmk + 中文字体（fonts-noto-cjk）+ ctex/gbt7714 等宏包；把 `templates/guosai/latex/` 复制为工作目录下的 `latex_project/`；生成 `ENV_REPORT.md`。
3. 读取 `ENV_REPORT.md`，把关键结论写入 `plan.md`（TeX 是否可用、gbt7714 是否可用、是否降级）。
4. 环境装载失败不影响建模工作流：照常推进 01-07，仅在 06 排版阶段按 08 决策流程降级并留痕。

### Step 1 询问偏好（只问影响流程的问题）

1. **赛事类型**：国赛/华数杯/华为杯/华中东三省/统计建模/MCM-ICM……决定论文模板族。
2. **论文语言**：中文/英文（MCM/ICM/COMAP 强制英文）。
3. **子问题数量**：是否已明确（未明确则由 01 模块分析确定）。
4. **排版引擎**：如系统具备 Typst/LaTeX 环境，询问偏好；否则使用系统默认 PDF 产出方式（见 08_tools）。

将选择记录到 `plan.md`。

### Step 2 生成计划与待办

在当前工作目录创建：

- `plan.md`：整体方案、建模方向、阶段顺序、预期产物、风险控制。
- `todo.md`：分阶段 checklist，每完成一阶段更新状态。

### Step 3 按序调度模块

按 `todo.md` 顺序执行，每阶段结束后更新状态，阶段产出文件路径见上方流水线图。

## 项目目录约定

```text
.
├── plan.md                      # 总控：方案与偏好
├── todo.md                      # 总控：待办清单
├── reports/                     # 各阶段文档
│   ├── ANALYSIS_REPORT.md       # 01-03：赛题分析-建模设计报告
│   ├── RESULTS_REPORT.md        # 04：计算结果
│   └── VERIFY_REPORT.md         # 07：验证验收
├── code/                        # 04：可复现代码（problem1.py, problem2.py, ...）
├── results/                     # 04：结果数据与中间产物
├── figures/                     # 04+05：图表 PDF 与源文件
└── paper/                       # 06：论文
```

## 阶段边界（硬约束）

- 数值可追溯：论文中每个数值必须能追溯到 `RESULTS_REPORT.md` 或结果数据文件，禁止在写作阶段重新估算。
- 图表分工：数据图（折线/柱状/热力/箱线等）归 04；非数据图（路线图/流程图/架构图）归 05，不重复绘制。
- 写作独立：06 只基于真实结果写作，不编造数值结论；正文不得出现内部文件名、目录名、工作流痕迹。
- 排版边界：国赛论文**默认用内置 LaTeX 工程排版**（06「论文排版（必做）」、08 决策流程）——像数模论文是硬要求，禁止自由排版（Markdown 直出/纯 Word 自由样式）交付；降级必须留痕并对齐版式底线，由 07 版式验收把关。
- 验证兜底：07 发现硬错误必须修复后重验；发现模型层错误则标记"需返回前序阶段"。

## 多角色协作模式（可选）

默认按 01-08 单执行者 SOP 执行。任务复杂度高（多子问题、多模型、数据量大）或用户明确要求时，可启用 **多角色协作模式**（详见 `modules/09_roles_coordination.md`）：

- **五角色分工**：协调者（总控调度）/ 建模者（01-03）/ 代码者（04）/ 写作者（05-06）/ 评审者（07）。
- **A2A 交接契约**：角色间只传递结构化产物，禁止口头式交接。
- **HIL 检查点**：问题拆解确认、建模方案确认、最终论文评审确认，三个关键节点暂停等用户决策（6 种决策动作）。
- **分层评审**：L1 建模方案 / L2 代码结果 / L3 论文章节 / L4 全文，各层独立维度 + 权重 + 0-10 评分。
- **迭代循环**：评审意见结构化输出（score/维度分/feedback/suggestions/revision_areas）→ 分发回对应角色修复 → 复验；默认最多 3 轮。
- 在 `plan.md` 中声明"协作模式=multi-agent"即可启用；两种模式共用同一套 norms 规范、产物契约与验收标准。

## 模板族

论文模板按赛事类型组织在 `templates/` 下（`templates/README.md` 有总览）。国赛（CUMCM）模板族 `templates/guosai/` 已按 2025 修订稿填充，启动时按 Step 1 确定的赛事类型选择对应模板族。其中 **可编译 LaTeX 工程** 在 `templates/guosai/latex/`（document.tex + cumcmthesis.cls + texfile/ 分节），默认已按 2025 修订稿处理（不要目录、摘要页起阿拉伯页码、关键词加粗），冲突裁决见其 README.md。**国赛论文默认在此工程上排版**（见 06「论文排版（必做）」），保证"latex 完整格式正确美观"，不以 Typst/Word 自由排版代替。

## 内置资源

skill 附带可直接调用的工具与素材（不强制使用，按需）：

- `scripts/paper_search.py`：真实文献检索/核验/BibTeX 生成（OpenAlex + Crossref 双引擎，仅标准库 + 联网），供 06 参考文献核验链使用。
- `scripts/render_template.py` + `scripts/templates/`：11 个开箱即用的科研绘图模板（SHAP 组合/云雨图/ROC-CI/泰勒图/相关矩阵/边缘分布/3D 曲面/环形热图/和弦图等），预览见 `assets/previews/`，目录见 `references/figure-catalog.md`。
- `references/plot-recipes.md`：模板自定义改法的实现要点。

## 规范知识库

需要领域判断时读取 `references/norms.md`（共享规范库：题型识别、选型决策树、各类模型防错、写作规范、验收标准）。该文件只作规范参考，不替代各模块的流程约定。
