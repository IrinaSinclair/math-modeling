# 模块 04 · 编程求解

> 状态：已就绪（硬性规范 + 代码模板要点 + 结果报告字段模板）
> 上游：03_modeling_design（ANALYSIS_REPORT.md 中的任务清单）
> 下游：05_visualization / 06_paper_writing

## 定位

把建模方案落实为可复现代码，跑出可信结果，记录全部关键数值与校验过程，产出论文可引用的数据图表。

## 输出

- `code/`：按子问题划分的可复现代码（problem1.py / problem2.py / ... 按实际数量调整）。
- `results/`：中间数据、模型参数、迭代历史、校验日志。
- `reports/RESULTS_REPORT.md`：运行环境、数据预处理、各子问题结果、灵敏度分析、约束校验、与建模报告的一致性说明、可复现运行方式。
- `figures/`：数据驱动图表 PDF（矢量）。

## 工作流骨架

1. 按 plan.md 目录约定创建 `code/`、`figures/` 骨架。
2. 逐子问题实现：读数据 → 实现模型 → 验证约束 → 输出核心结果 → 绘制图表 → 写入 RESULTS_REPORT.md。
3. 优化类先保证可行解再优化目标；预测类做训练/验证划分或合理误差评估；评价类说明指标方向、归一化方法和权重来源。
4. 保存关键中间过程数据与运行日志，保证可复现。

## 硬性规范（依据 MathModelAgent norms）

- 代码必须兑现建模报告中的算法、约束和参数；必须替代时在结果记录里说明原因与影响。
- **先保证可行解，再追求优化目标**；任何输出方案逐条回代检查约束。
- 启发式算法：固定随机种子、多次独立运行、报告均值与标准差、与精确解对比。
- 结果文件记录：关键参数、核心数值、约束检查、灵敏度/鲁棒性结果、可复现运行方式。
- 所有论文将引用的数值必须能追溯到结果记录，禁止在论文阶段重新估算或换一套舍入口径。
- 数据读取后先检查编码、列名、形状、单位、缺失值和异常值，不在数据错位时继续建模。
- **数据清洗必做** [U]：识别并剔除不合理数据（异常值、明显错误记录）后再建模；清洗规则、剔除数量与依据必须记录在 RESULTS_REPORT.md，正文可引用，避免评审指出"未剔除不合理数据"
- 预测代码防数据泄露：划分后再 fit scaler/encoder；时序不随机打乱；测试集不参与调参。
- 整数变量、0-1 变量不能停留在连续解；取整后必须重验可行性，不可行时用明确的修复启发式。
- `scipy.optimize.minimize` 只做最小化，最大化对目标取负并在记录中还原真实值；不等式约束方向 `fun(x) >= 0`。

## 代码模板要点 [S]

> 调研来源：领域知识（2026-08-19）。以下为骨架要点与关键 API 提示，实现时按赛题细化。

### 1. 优化求解器

```python
# LP：scipy（注意默认最小化，A_ub 是 <= 方向）
from scipy.optimize import linprog
res = linprog(c, A_ub=A_ub, b_ub=b_ub, A_eq=A_eq, b_eq=b_eq, bounds=bounds)

# MIP：PuLP（变量类型控制）
import pulp
prob = pulp.LpProblem("prob", pulp.LpMinimize)
x = pulp.LpVariable("x", lowBound=0, cat=pulp.LpInteger)   # 或 LpBinary
prob += pulp.lpSum(...)  # 目标
prob += pulp.lpSum(...) <= ...  # 约束
prob.solve()

# MIP：OR-Tools CP-SAT（处理整数/0-1 更稳）
# from ortools.sat.python import cp_model

# 坑：bounds 数量必须与变量数一致；reshape 维度；MIP 先有可行解再谈最优
```

### 2. 时序建模

```python
# ARIMA 定阶：ADF 检验定 d；ACF/PACF 或 AIC/BIC 定 p,q
# import statsmodels.api as sm
# model = sm.tsa.ARIMA(y, order=(p,d,q)).fit()

# 划分：不随机 shuffle；时序用 TimeSeriesSplit 或固定前 80% 训练
# 评价：RMSE/MAE/MAPE；预测区间用残差 std
```

### 3. ML 流程（sklearn）

```python
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler
from sklearn.ensemble import RandomForestRegressor
from sklearn.pipeline import Pipeline
from sklearn.model_selection import GridSearchCV

X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2,
                                                    stratify=y)  # 分类用 stratify
scaler = StandardScaler()
X_train = scaler.fit_transform(X_train)   # 只在训练集 fit
X_test  = scaler.transform(X_test)        # 测试集只用 transform

pipe = Pipeline([('scaler', StandardScaler()),
                 ('model', RandomForestRegressor(random_state=42))])
grid = GridSearchCV(pipe, param_grid, cv=5, scoring='neg_mean_squared_error')

# 类别不平衡：class_weight='balanced' 或重采样；指标用 F1/AUC 而非 accuracy
```

## 结果报告标准字段模板 [S]

`reports/RESULTS_REPORT.md` 建议结构（每个子问题段落固定，保证论文可追溯）：

```markdown
# 运行环境
- OS / Python 版本 / 关键库版本（numpy、scipy、pandas、sklearn、matplotlib）

# 数据预处理记录
- 原始文件 → 清洗规则 → 剔除数量/依据 → 最终行数

# 子问题结果
## 问题一
- 模型与参数
- 关键数值（与论文引用一一对应）
- 约束校验结果（逐条回代）
## 问题二（同结构）

# 灵敏度分析
- 参数 / 范围 / 结果 / 结论

# 可复现运行方式
- 命令序列 + 固定随机种子 + 预期运行时间
```

