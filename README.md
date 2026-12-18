# CUPE - 大物实验计算器

> 我只能用一次，但是分享出来就可以一直有人用。

大学物理实验（College Physics Experiments, CUPE）自动化数据处理、不确定度评定与实验报告排版工具集。

## 基本介绍

本项目覆盖 **大学物理实验 1 / 2** 的常见实验数据处理，采用 Python + Jupyter Notebook 实现，并配有 Typst 实验报告模板示例与少量传统 Excel 表格参考。

纯粹 vibe code（主要由 Gemini 与 Claude 协作编写），但内置了严格的计量学与数值计算规范，质量有保障。欢迎提 Issue 请求新增实验，也欢迎直接提 PR 一起完善。

### 核心特性

- **全链路高精度计算**：底层统一基于 `decimal.Decimal`，杜绝二进制浮点截断误差。
- **规范不确定度评定**：严格遵循《大学物理实验》教学大纲与 JJF 1059 规范，支持 A/B 类不确定度合成、误差传递、逐差法及最小二乘法线性回归。
- **严格科学修约**：内置**四舍六入五凑偶（`ROUND_HALF_EVEN`）**修约逻辑，不确定度统一保留 1 位有效数字，主值末位自动与不确定度对齐。
- **开箱即用**：所有实验 Notebook 均采用非阻塞式数据配置，将单元格中的原始读数替换为自己的实测数据后一键运行即可得到完整计算过程、结果与图表。

## 项目结构

```text
Calculators/
├── python/                  # 核心数据处理代码（推荐直接使用）
│   ├── utils/               # 公共统计、修约、角度解析与 I/O 工具包
│   └── *.ipynb              # 各实验独立数据处理 Notebook（已收录 19 个实验）
├── reports/                 # Typst 实验报告源码、编译产物 PDF 及实验图片
│   ├── images/              # 报告插图与实测对比图（Git LFS 管理）
│   ├── *.typ                # 实验报告 Typst 源码
│   └── *.pdf                # 编译生成的 PDF 成品（Git LFS 管理）
├── Excel/                   # 传统 Excel 数据记录表参考（Git LFS 管理）
├── AGENTS.md                # AI 协作开发指引与大物实验计算规范
└── requirements.txt         # Python 运行依赖
```

## 已收录实验清单

### Python Notebook（`python/`）

| 分类 | 实验名称 | 文件链接 |
| :--- | :--- | :--- |
| **基础测量与力学** | 长度直接测量 | [长度直接测量.ipynb](./python/长度直接测量.ipynb) |
| | 角度直接测量 | [角度直接测量.ipynb](./python/角度直接测量.ipynb) |
| | 杨氏模量测量 | [杨氏模量测量.ipynb](./python/杨氏模量测量.ipynb) |
| | 蓖麻油粘滞系数测量 | [蓖麻油粘滞系数测量.ipynb](./python/蓖麻油粘滞系数测量.ipynb) |
| | 拉脱法测液体表面张力系数 | [拉脱法测液体表面张力系数.ipynb](./python/拉脱法测液体表面张力系数.ipynb) |
| | 声速测量 | [声速测量.ipynb](./python/声速测量.ipynb) |
| | 反射式多普勒效应综合实验 | [反射式多普勒效应综合实验.ipynb](./python/反射式多普勒效应综合实验.ipynb) |
| **热学** | 导热系数与比热容测量 | [导热系数与比热容测量.ipynb](./python/导热系数与比热容测量.ipynb) |
| | 温度传感器测试及半导体致冷控温实验 | [温度传感器测试及半导体致冷控温实验.ipynb](./python/温度传感器测试及半导体致冷控温实验.ipynb) |
| **电磁学** | 电桥法测量电阻 | [电桥法测量电阻.ipynb](./python/电桥法测量电阻.ipynb) |
| | 霍尔效应实验 | [霍尔效应实验.ipynb](./python/霍尔效应实验.ipynb) |
| | RLC 电路综合实验 | [RLC电路综合实验.ipynb](./python/RLC电路综合实验.ipynb) |
| **光学** | 迈克尔逊干涉仪测量光波波长 | [迈克尔逊干涉仪测量光波波长.ipynb](./python/迈克尔逊干涉仪测量光波波长.ipynb) |
| | 牛顿环曲率半径测量 | [牛顿环曲率半径测量.ipynb](./python/牛顿环曲率半径测量.ipynb) |
| | 光的偏振实验 | [光的偏振实验.ipynb](./python/光的偏振实验.ipynb) |
| | 红外物理特性及应用实验 | [红外物理特性及应用实验.ipynb](./python/红外物理特性及应用实验.ipynb) |
| **近代物理与传感器** | 光电效应和普朗克常数的测定 | [光电效应和普朗克常数的测定.ipynb](./python/光电效应和普朗克常数的测定.ipynb) |
| | 密立根油滴实验 | [密立根油滴实验.ipynb](./python/密立根油滴实验.ipynb) |
| | 光敏传感器光电特性实验 | [光敏传感器光电特性实验.ipynb](./python/光敏传感器光电特性实验.ipynb) |

### 实验报告（`reports/`）

- RLC 电路综合实验报告：[Typst 源码](./reports/RLC电路综合实验报告.typ) / [PDF 成品](./reports/RLC电路综合实验报告.pdf)

### Excel 参考表（`Excel/`）

- [伏安特性.xlsx](./Excel/伏安特性.xlsx)
- [单缝衍射.xlsx](./Excel/单缝衍射.xlsx)
- [导热比热系数.xlsx](./Excel/导热比热系数.xlsx)
- [霍尔效应.xlsx](./Excel/霍尔效应.xlsx)

## 快速开始

### 1. 克隆仓库

仓库中的 Excel 表格、PDF 报告与实验图片通过 **Git LFS** 管理，克隆前请先安装并初始化 `git-lfs`：

```bash
git lfs install
git clone https://github.com/SOR2171/Calculators-for-University-Physics-Experiment.git
cd Calculators-for-University-Physics-Experiment
```

### 2. 安装 Python 依赖

建议使用虚拟环境（`.venv`）：

```bash
python -m venv .venv
# Windows (PowerShell)
.\.venv\Scripts\Activate.ps1
# Linux / macOS
# source .venv/bin/activate

pip install -r requirements.txt
```

### 3. 运行实验 Notebook

在 VS Code、Jupyter Lab 或 PyCharm 中打开 `python/` 下对应的 `.ipynb` 文件（以仓库根目录作为工作目录以确保 `from python.utils import ...` 正常导入），将原始数据单元格中的 `Decimal("...")` 替换为你的实测数据，点击 **Run All** 即可。

### 4. 编译 Typst 实验报告（可选）

如需重新生成 PDF 实验报告，可安装 [Typst](https://typst.app/) 后在仓库根目录执行：

```bash
typst compile reports/RLC电路综合实验报告.typ reports/RLC电路综合实验报告.pdf
```

## 公共工具包 (`python/utils`)

所有实验共享 [python/utils](./python/utils) 中的标准计算接口：

| 模块 | 主要接口 | 功能说明 |
| :--- | :--- | :--- |
| [formatting.py](./python/utils/formatting.py) | `scientific_round`, `parse_angle_to_minutes`, `format_minutes_as_angle`, `get_decimal_places` | 四舍六入五凑偶科学修约、度分秒与弧分互转、原始小数位数推断 |
| [stats.py](./python/utils/stats.py) | `calculate_stats`, `linear_regression` | 均值、样本标准差、A/B 类及合成不确定度、一元线性回归与斜率不确定度 |
| [io.py](./python/utils/io.py) | `input_decimal`, `input_float`, `input_int`, `input_data_group` | 终端交互式数据录入辅助函数 |

## 贡献指南

欢迎通过 Issue 或 Pull Request 补充新实验或修正计算细节。新增 Notebook 或使用 AI 辅助编写时，请参考 [AGENTS.md](./AGENTS.md) 中的高精度计算、不确定度评定与修约规范，以保持全仓库风格与口径一致。
