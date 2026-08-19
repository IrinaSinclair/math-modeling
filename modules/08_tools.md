# 模块 08 · 工具调用准则

> 状态：已就绪（SOP 指令：环境探测与排版决策流程，执行者照办）
> 适用范围：全程生效，不随阶段切换

## 定位

定义本 skill 运行所需的工具与环境约定，确保在任何 harness 下可移植、可复现。这是"可分发性"的关键：**所有工具约定只写命令与规则，不绑定特定平台的内部机制。**

## 工具清单（按需启用）

| 用途 | 工具/命令 | 说明 |
| --- | --- | --- |
| Python 运行 | `python3` / `python` | 所有数值任务统一用 Python |
| 代码执行 | shell 执行 | 运行脚本、查看输出 |
| PDF 导出 | 见下 | 按环境可用性选择 |
| 绘图 | matplotlib（PDF 矢量） | 数据图 |
| 文件读写 | 标准文件工具 | 数据、结果、论文中间产物 |

## 工作目录约定

- 在用户指定目录下创建 `plan.md`、`todo.md`、`reports/`、`code/`、`results/`、`figures/`、`paper/`。
- 不在系统临时目录中建工程。

## 排版与 PDF 产出（关键可移植约定）

优先顺序（按环境可用性选择，记录到 plan.md）：

1. Typst（如系统具备）——编译快、公式与中英文支持好。
2. LaTeX（XeLaTeX 处理中文）——模板全、排版精细。
3. Word 文档（python-docx）+ 系统转 PDF——兼容性好。

选定后：论文正文写在 `paper/` 下；所有图表以 PDF 矢量导入；编译一次通过后再交付。

## 通用准则

- 所有代码运行固定随机种子；记录运行环境与依赖版本。
- 数值输出保留足够精度，论文舍入规则在 RESULTS_REPORT.md 统一说明。
- 出错时先看报错全文再修，不盲改；修复后重跑验证。
- 下载/安装依赖前确认网络与许可，不引入不必要的大依赖。

## 标准环境探测流程（开工必做）[S]

> 执行者开工第一步：按下列命令探测环境，把结果完整填入 plan.md 的"运行环境"固定模板。**缺什么就装什么**（pip 安装依赖、apt 安装排版工具或按下方决策流程选替代方案），不得在依赖缺失的情况下继续执行数值任务。

```bash
python3 --version
python3 -c "import numpy, scipy, pandas, sklearn, matplotlib; print('OK')"  # 逐个 try/except
which typst xelatex pandoc
fc-list :lang=zh | head   # 中文字体可用性
```

结果写入 plan.md 固定模板：

```markdown
## 运行环境
- Python: [版本]
- 科学计算库: [numpy/scipy/pandas/sklearn/matplotlib 版本或缺失]
- 排版工具: [typst/xelatex/pandoc/无]
- 中文字体: [Noto CJK 等]
```

### 环境准备指令（缺什么装什么）

- 数值依赖缺失：`pip install numpy scipy pandas scikit-learn matplotlib`（按项目实际需要增减，不引入无关大依赖）。
- 排版工具缺失：按下方"排版方案决策流程"依次探测，优先选可用的方案；三者都不可用则向用户确认安装方案（推荐先装 pandoc/typst 或改用 Word 流程）。
- 中文字体缺失：`apt install fonts-noto-cjk`（Debian/Ubuntu）或按系统安装对应 CJK 字体；论文正文字体按赛区要求。
- 安装前确认网络与许可；安装后重跑探测命令复核并更新 plan.md。

## 排版方案决策流程 [S]

按优先级探测可用性，选定后记录到 plan.md：

1. **Typst**（如具备）——编译快、公式与中英文支持好；
2. **LaTeX（XeLaTeX）**——模板全、排版精细；选 LaTeX 时优先用国赛工程 `templates/guosai/latex/`（document.tex + texfile/ 分节 + cumcmthesis.cls），**冲突裁决见该目录 README.md**；
3. **Word（python-docx）+ 系统转 PDF**——兼容性好。

LaTeX 编译依赖提醒：`cumcmthesis.cls` 与 `gbt7714-numerical` 样式需 TeX Live 含相应宏包（`texlive-lang-chinese` + `texlive-publishers`/gbt7714）。缺 gbt7714 时临时改用 `unsrt` 并在 VERIFY_REPORT.md 注明与 GB/T 7714 的差异，不得因此编造参考文献。


