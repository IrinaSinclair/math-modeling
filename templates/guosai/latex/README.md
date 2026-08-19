# 国赛 LaTeX 工程（cumcmthesis 模板）

> 来源：mma-paper skill 附带模板（2026-08-19 收编）。基于 `cumcmthesis.cls` 的完整可编译工程，
> 与 `../*.md`（承诺书/编号页/摘要页说明）配合使用：md 管**页面规范**，本目录管**排版实现**。

## 文件

- `document.tex`：主文件（`\input{texfile/...}` 分节加载，题号/队伍编号在开头 `\tihao`/`\baominghao` 处填）。
- `cumcmthesis.cls`：文档类（勿改）。
- `texfile/`：1abstract 摘要 / 2ProblemRestatement 问题重述 / 3ProblemAnalysis 问题分析 /
  4AssumptionAndSign 假设与符号 / 5MakeModel 建模求解 / 6ErrorAnalysis 误差分析 /
  7ModelEvaluation 模型评价 / 8Reference 参考文献 / 9Appendix 附录。
- `book.bib`：BibTeX 文献库（**参考文献必须经 06 模块核验链生成**，见 `modules/06_paper_writing.md`）。
- `code/`：代码示例（Python/MATLAB）与参考文献条目生成脚本。
- `常用LaTex代码指令.txt`：LaTeX 常用指令速查。
- `clean.bat`：清理编译中间文件。

## 编译

需要 XeLaTeX（中文支持）+ 常规宏包。典型流程：

```bash
xelatex document
bibtex document        # 有参考文献时
xelatex document
xelatex document
```

## ⚠️ 版式与国赛 2025 修订稿的关系（已按官方文件处理）

本模板源自经典版式（默认带目录、正文前用罗马数字页码）。**裁决原则：以官方文件为准**——按 2025 修订稿[U]，
`document.tex` 已默认改成：页码从摘要专用页起、阿拉伯数字从 1 开始，不要目录。若某赛区/某年官方通知允许经典版式，
按 document.tex 顶部注释还原开关，并在 VERIFY_REPORT.md 留痕。

| 项 | document.tex 现默认 | 2025 修订稿[U] | 说明 |
| --- | --- | --- | --- |
| 目录 | 无（`\tableofcontents` 已注释） | 不要目录 | 默认已对齐；要经典版式则取消注释 |
| 页码 | 摘要页起阿拉伯 1（`\pagenumbering{arabic}` 前置） | 摘要页起阿拉伯 1，页脚中部 | 默认已对齐；经典版式需还原 Roman + arabic 两处 |
| 摘要 | 单独 .tex，标题由 `\maketitle` 输出 | 摘要专用页含标题，不超一页 | 与 `../zhai_yao_ye.md` 核对内容 |
| 关键词 | 已用 `\textbf{}` 加粗 | 关键词加粗 [U] | 默认已对齐 |
| 电子版 | `withoutpreface` 去掉封面/承诺书/编号页 | 电子版不含承诺书/编号页，第一页为摘要页 | 默认已对齐，保持 |
| 页边距 | cls 内 `geometry 25mm` | ≥2.5cm | 默认已对齐 |

**裁决原则**：一切以赛区/组委会当年官方通知为准；默认按 2025 修订稿执行，选用经典版式必须留痕。
