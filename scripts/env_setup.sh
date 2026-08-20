#!/usr/bin/env bash
# ============================================================================
# math-modeling skill · 环境装载脚本（env_setup.sh）
# 目的：让任何 agent 读取本 skill 后，第一步即可自动"装载一切相关必要"——
#       探测并安装论文排版所需工具链（XeLaTeX + 中文字体 + 常用/国赛宏包），
#       把内置国赛 LaTeX 工程复制到工作目录，并输出 ENV_REPORT.md 供后续决策。
#
# 用法：
#   bash scripts/env_setup.sh            # 默认：探测 + 自动安装（需 root/apt）
#   bash scripts/env_setup.sh --check    # 只探测不安装，仍生成 ENV_REPORT.md
#   bash scripts/env_setup.sh --install  # 同默认
#
# 产物：当前工作目录下生成 ENV_REPORT.md（环境清单 + 安装/缺失结论）
# 原则：只探测与排版/复现相关项，不污染系统；装不上的项明确写进报告并给出降级路径。
# ============================================================================
set -uo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MODE="${1:---install}"
WORKDIR="$(pwd)"
REPORT="$WORKDIR/ENV_REPORT.md"
# 模板复制目标：工作目录下 latex_project/（不改动 skill 本体）
LATEX_DST="$WORKDIR/latex_project"

: > "$REPORT"
{
  echo "# 环境装载报告（env_setup.sh）"
  echo ""
  echo "- 生成时间：$(date '+%Y-%m-%d %H:%M:%S %Z')"
  echo "- 模式：${MODE}"
  echo "- 工作目录：${WORKDIR}"
  echo ""
} >> "$REPORT"

ok()   { echo "[ OK ] $1"; }
warn() { echo "[WARN] $1"; }
note() { echo "[NOTE] $1"; }

echo "== math-modeling 环境装载（${MODE}）=="

# --------------------------------------------------------------------------
# 1. TeX 工具链（XeLaTeX / latexmk）
# --------------------------------------------------------------------------
echo ""; echo ">> [1/4] TeX 工具链"
tex_engine="xelatex latexmk"
tex_missing=""
for t in $tex_engine; do
  command -v "$t" >/dev/null 2>&1 || tex_missing="$tex_missing $t"
done
if [ -z "$tex_missing" ]; then
  ok "TeX 引擎已具备：${tex_engine}"
  echo "- [x] TeX 引擎：${tex_engine}" >> "$REPORT"
else
  warn "缺失 TeX 引擎：${tex_missing}"
  echo "- [ ] TeX 引擎：${tex_missing}" >> "$REPORT"
fi

# --------------------------------------------------------------------------
# 2. TeX 宏包（ctex/国赛 cls 依赖 + gbt7714 参考文献样式）
# --------------------------------------------------------------------------
echo ""; echo ">> [2/4] TeX 宏包"
pkg_missing=""
for sty in ctex fancyhdr titlesec multicol siunitx booktabs; do
  kpsewhich "$sty.sty" >/dev/null 2>&1 || pkg_missing="$pkg_missing $sty"
done
kpsewhich gbt7714.sty >/dev/null 2>&1 || pkg_missing="$pkg_missing gbt7714"
if [ -z "$pkg_missing" ]; then
  ok "宏包齐全（含 gbt7714）"
  echo "- [x] 宏包：ctex fancyhdr titlesec multicol siunitx booktabs gbt7714" >> "$REPORT"
else
  warn "缺失宏包：${pkg_missing}（gbt7714 缺失时参考文献降级用 unsrt，见 08 模块）"
  echo "- [ ] 宏包：${pkg_missing}" >> "$REPORT"
fi

# --------------------------------------------------------------------------
# 3. 中文字体（ctex 在 Linux 依赖 CJK 字体）
# --------------------------------------------------------------------------
echo ""; echo ">> [3/4] 中文字体"
zh_fonts=$(fc-list :lang=zh 2>/dev/null | wc -l)
if [ "${zh_fonts:-0}" -ge 1 ]; then
  ok "中文字体 ${zh_fonts} 个可用（如 Noto/Fandol）"
  echo "- [x] 中文字体：${zh_fonts} 个" >> "$REPORT"
else
  warn "无中文字体（ctex 编译可能报字体缺失）"
  echo "- [ ] 中文字体：无" >> "$REPORT"
fi

# --------------------------------------------------------------------------
# 4. Python 绘图/数值库（探测 + 给出安装命令；不自动动系统 python）
# --------------------------------------------------------------------------
echo ""; echo ">> [4/4] Python 绘图/数值库"
if python3 -c "import matplotlib,seaborn,numpy,pandas,scipy" >/dev/null 2>&1; then
  ok "Python 绘图/数值库齐全"
  echo "- [x] Python：matplotlib seaborn numpy pandas scipy" >> "$REPORT"
else
  warn "当前 python3 缺绘图/数值库；按项目使用的 python 环境执行："
  note "  python3 -m pip install --break-system-packages matplotlib seaborn numpy pandas scipy"
  echo "- [ ] Python 绘图库：缺失（命令见上，按项目 python 环境执行）" >> "$REPORT"
fi

# --------------------------------------------------------------------------
# 5. 复制内置国赛 LaTeX 工程到工作目录
# --------------------------------------------------------------------------
echo ""; echo ">> [5] 复制国赛 LaTeX 工程"
SRC_LATEX="$SKILL_DIR/templates/guosai/latex"
if [ -d "$SRC_LATEX" ]; then
  if [ -d "$LATEX_DST" ]; then
    note "latex_project/ 已存在，跳过复制（要重置请先删除该目录）"
    echo "- [x] LaTeX 工程：已在 $LATEX_DST（本次跳过）" >> "$REPORT"
  else
    cp -r "$SRC_LATEX" "$LATEX_DST"
    ok "已复制 LaTeX 工程 → ${LATEX_DST}"
    echo "- [x] LaTeX 工程：已复制到 $LATEX_DST" >> "$REPORT"
  fi
else
  warn "skill 内缺少 templates/guosai/latex/（模板工程缺失）"
  echo "- [ ] LaTeX 工程：skill 内未找到" >> "$REPORT"
fi

# --------------------------------------------------------------------------
# 自动安装（仅 --install 且 root）
# --------------------------------------------------------------------------
if [ "$MODE" = "--install" ] && [ "$(id -u)" = "0" ]; then
  if [ -n "$tex_missing" ] || [ -n "$pkg_missing" ]; then
    echo ""; echo ">> [安装] 使用 apt 安装 TeX 工具链与宏包（Debian/Ubuntu）"
    echo "- 需要下载数百 MB，安装后约占 1-3GB，请确认磁盘充足。"
    DEBIAN_FRONTEND=noninteractive apt-get update -y >/dev/null 2>&1
    DEBIAN_FRONTEND=noninteractive apt-get install -y \
      texlive-xetex texlive-lang-chinese texlive-latex-extra \
      texlive-publishers fonts-noto-cjk latexmk \
      >/dev/null 2>&1 && echo "[ OK ] apt 安装完成" || echo "[FAIL] apt 安装未完成，见上方报错"
    # 安装后复检
    command -v xelatex >/dev/null 2>&1 && echo "- [x] xelatex 复检通过" >> "$REPORT" || echo "- [ ] xelatex 仍不可用" >> "$REPORT"
    kpsewhich gbt7714.sty >/dev/null 2>&1 && echo "- [x] gbt7714 复检通过" >> "$REPORT" || echo "- [ ] gbt7714 仍缺（编译时降级 unsrt 并留痕）" >> "$REPORT"
  else
    echo ""; echo ">> [安装] TeX 链已齐备，无需安装"
  fi
elif [ "$MODE" = "--install" ] && [ "$(id -u)" != "0" ]; then
  warn "非 root，跳过自动安装；请让管理员执行：apt-get install texlive-xetex texlive-lang-chinese texlive-latex-extra texlive-publishers fonts-noto-cjk latexmk"
fi

echo ""
echo "== 环境报告已写入 ${REPORT} =="
echo "按报告决定排版路径：LaTeX 可用 → 用 latex_project/ 工程；不可用 → 走 06/08 降级分支并留痕。"
