# math-modeling skill 变更日志

> 本文件记录 skill 从建立到当前版本的全部改动。版本号与 `SKILL.md` / `references/norms.md` 变更记录保持一致。
> 最新版本：**v0.4.1**（2026-08-19）

---

## v0.4.1（2026-08-19）— LaTeX 工程收编 + 全量冲突审计

### 收编 CUMCM LaTeX 工程
- 新增 `templates/guosai/latex/`：由 mma-paper skill 附带模板迁入，完整可编译工程：
  - `document.tex`（主文件，分节加载）、`cumcmthesis.cls`（文档类）
  - `texfile/` 九节结构：1abstract 摘要 / 2ProblemRestatement 问题重述 / 3ProblemAnalysis 问题分析 / 4AssumptionAndSign 假设与符号 / 5MakeModel 建模求解 / 6ErrorAnalysis 误差分析 / 7ModelEvaluation 模型评价 / 8Reference 参考文献 / 9Appendix 附录
  - `book.bib`（BibTeX 文献库）、`code/`（Python/MATLAB 示例 + 文献条目生成脚本）、`常用LaTex代码指令.txt`、`clean.bat`
- 新增 `templates/guosai/latex/README.md`：用法、编译流程、与 2025 修订稿的对应关系。
- 06 模块"模板族"、`templates/guosai/README.md` 同步登记。

### 冲突裁决（原则：以官方文件为准）
- **页码/目录**：模板原为经典版式（带目录、前置罗马页码），与 2025 修订稿[U]"不要目录、页码从摘要专用页起阿拉伯数字 1"冲突。
  按裁决原则默认改 `document.tex` 为合规版（`\pagenumbering{arabic}` 前置、注释 `\tableofcontents`）；经典版式保留为注释开关。
- **关键词加粗**：06 规范要求摘要关键词加粗，模板原只加粗"关键词："标签 → 1abstract.tex 改为 `\keywords{\textbf{...}}`。
- **页边距**：cls 内 `geometry 25mm`，与 2025 稿 ≥2.5cm 一致，无需改动。

### 冲突审计修复（无官方文件处按最合理方式统一）
- 07 模块新增"国赛 LaTeX 工程版式"验收项（核对未被误改回经典版式）。
- 08 模块排版决策指向 `templates/guosai/latex/`，补充 gbt7714 宏包依赖说明（缺失时降级 unsrt 且注明差异，不得编造文献）。
- 07 / 09 分层评审示例 JSON 维度名统一为权重表正式名（"创新性"→"创新性与适配性"、"可视化方案质量"→"可视化方案"）。
- norms §8 论文结构行补充指针：完整九节结构与"结果分析/灵敏度分析"章节要求以 06 模块为准。

---

## v0.4.0（2026-08-19）— 融入外部四 skill 竞争力设定 + 11 绘图模板收编

### 四 skill 竞争力融入
- **05 图表生成**（重写）：两遍绘图法、高级图表菜单（13 类按数据特征选型）、示意图工程化纪律（栅格布局/语义箭头契约/中文断行预算/样式收敛）、
  非数据图自检闭环（机器体检→渲染 1:1→九区盘点→红队复审→自评分卡，<40 或任一维 ≤4 不交付）、高保真复刻证据链（visual-spec/layout-grid/asset-ledger/defect-log 四件套）、
  绘图质量基线（DPI≥300、全局统一样式、中文字体、模拟数据固定种子、诚实声明）。
  - 借鉴来源：paper-diagram / mathmodel-figure-templates / mma-paper。
- **06 论文撰写**：新增"参考文献真实核验（必做）"——search→verify→bib 三级核验链，DOI 反查权威元数据，禁止凭记忆手写条目；
  收编 `scripts/paper_search.py`（319 行，仅标准库 + 联网，OpenAlex + Crossref 双引擎）。借鉴：paper-search。
- **07 验证验收**：硬错误新增"参考文献真实性（DOI 可核验、无编造条目）"与"图表自检达标（机器体检 + 渲染已看 + 评分卡 ≥40）"。
- **norms.md**：新增 §5.5 图表示意图纪律速查节。

### 11 个科研绘图模板收编
- 新增 `scripts/render_template.py`（id / 英文别名 / 中文片段三级匹配）+ `scripts/templates/`（11 个 matplotlib 模板）+ `assets/previews/`（11 张预览）。
- 新增 `references/figure-catalog.md`（模板目录/意图）、`references/plot-recipes.md`（自定义改法）。
- 05 模块新增"内置科研绘图模板（开箱即用）"一节；SKILL.md"内置资源"章节登记。
- 模板清单：multiclass-shap-combo / paired-raincloud / cv-roc-ci / taylor-diagram / correlation-pairgrid / prediction-marginal-grid /
  rf-tpe-surface / grouped-corr-split-violin / grouped-circular-heatmap / urban-park-cooling-combo / nature-chord-diagram。
- 全部校验通过：语法 OK、--list 正常、9 种别名/中文片段解析正确。

---

## v0.3.0（2026-08-19）— 多角色协作模式

- 新增模块 09 多角色协作与迭代循环：五角色分工（协调/建模/代码/写作/评审）+ A2A 交接契约 + HIL 人在回路检查点（3 个，6 种决策动作）+
  L1-L4 分层评审（独立维度 + 权重 + 0-10 评分）+ 结构化评审意见 JSON + 默认 3 轮迭代循环 + 断点续传。
- SKILL.md 新增"多角色协作模式"章节；07 并入分层评审与评审意见标准格式；06 补充摘要四要素 / 段落式行文 / 每图 3 行分析 / 关键词 4-5 / 模型评价结构。
- 借鉴来源：MM-maker 多智能体协作设计 [S]。

---

## v0.2.0（2026-08-19）— 调研大补强（01-08 模块细化）

> 依据 norms.md 变更记录 [S]，逐模块补充调研与模板。

- 01：赛题文本解析五步法、附件数据探查流程（结构/质量/可用三层）、假设预检提问模板。
- 02：题型识别、选型决策树、模型适用性对比表（20+ 模型，含最小数据量建议）、CUMCM 2018-2024 历年题型规律、各类模型防错要点。
- 03：四类建模模板（优化精确/启发式、预测、评价、机理）+ 目标约束书写规范 + 灵敏度分析模板。
- 04：代码模板要点（scipy/PuLP/OR-Tools/statsmodels/sklearn 关键 API 与坑）+ 结果报告标准字段模板。
- 05：绘图风格与配色方案（Okabe-Ito 色盲友好）+ 图表模板清单 + 工具选型（drawio/TikZ/networkx/Graphviz/Mermaid）。
- 06：GB/T 7714 参考文献格式、行文风格规范、其它赛事要点（华数杯/华为杯/MCM-ICM）。
- 07：其它赛事提交物清单、评审视角检查项。
- 08：标准环境探测流程（开工必做）、排版方案决策流程（Typst/LaTeX/Word 优先级）。
- 国赛模板族 `templates/guosai/` 填充：承诺书 / 编号专用页 / 摘要页说明（按 2025 修订稿）。

---

## v0.1.0（2026-08-18）— skill 骨架建立

- 建立模块化流水线 01-08（赛题分析 → 模型选取 → 建模设计 → 编程求解 → 图表生成 → 论文撰写 → 验证验收 → 工具准则）。
- norms.md 骨架：题型识别、通用建模防错、数值与可复现性、论文写作规范、验收速查；填充国赛 2025 论文格式规范 [U]、
  教师反馈写作改进与评审教训 [U]、写作与评审要点速查 [U]。
- SKILL.md：SOP 执行方式、使用方式、触发条件、启动流程、项目目录约定、阶段边界硬约束。
- 设计原则：不凭空捏造方法论；规范来源标注 [S]/[U]/[V]；与赛事官方要求冲突时以官方当年通知为准并留痕。

---

## 附录：来源标注说明

- [S] 调研来源（MathModelAgent 仓库、领域知识、mcm.edu.cn、GB/T 7714 等，日期已标注）。
- [U] 用户提供的资料（2025 修订稿、教师反馈、写作与评审要点、外部四 skill 压缩包等）。
- [V] 实际运行验证（待填充）。
