# CSU Automation Lab Report LaTeX Template

中南大学自动化学院本科生实验报告 LaTeX 模板，对《中南大学自动化学院实验报告参考格式 (A4)》规范进行复刻。

*Designed with ❤️ by CSU Automation students.*

<p align="center">
  <img src="previews/main.png" alt="报告样例预览（三页拼合）" width="960">
</p>

## 特性

- 尽量对齐 Word 模板：页边距、字号、行距、表格宽度均按规范校准。
- 正文外框跨页自动闭合：通过 `eso-pic` + `TikZ` 在背景层绘制，跨页自动断开与延续。
- 图表编号按小节重置：`图 3-1` 样式，进入新的 `\labsection` 时自动归零。
- 字体随模板分发：宋体、黑体、楷体、仿宋、华文楷体 置于 `fonts/`，通过 Git LFS 拉取，**无需向操作系统安装任何字体**。
- 模块化目录结构：实验信息与章节内容分别放在 `contents/info.tex` 和 `contents/chapter*.tex`，撰写新报告时无需改动 `main.tex`。

## 编译

需要 **XeLaTeX**（用于 CJK 字体与 `fontspec`/`xeCJK`）。

```bash
xelatex main.tex   # 首次编译
xelatex main.tex   # 第二遍：稳定交叉引用与页码
```

成功后生成 `main.pdf`。

> 字体文件通过 Git LFS 管理。首次克隆后请确认本机已 `git lfs install`，否则 `fonts/` 下的 `.ttf/.ttc` 会是 LFS 指针文件而非真实字体。

## 使用

### 1. 填写信息

编辑 `contents/info.tex`：

```latex
\course{机器人学}
\major{自动化}        \classno{自动化2101}
\stuname{张三}        \stuid{8210210101}
\planweek{三}         \plansession{1-2}
\realweek{三}         \realsession{1-2}
\place{机器人实验室}   \benchno{05}
\teacher{李四}        \advisor{王五}

\expname{机器人正运动学与 D-H 参数建模}
```

留空的字段会仅渲染为下划线。

### 2. 撰写正文

在 `contents/chapter1.tex` ~ `chapter5.tex` 中书写实验内容。`main.tex` 已经把这五个文件依次 `\input` 进 `labbody` 环境，普通 LaTeX 语法即可：

```latex
% contents/chapter1.tex
\labsection{一、实验原理、目的与要求}
\labsubsection{1.1 实验原理}
这里是正文。默认宋体小四号字，固定行距 20pt，首行缩进 2 字符。

\labsection{二、实验仪器设备及环境}
\begin{itemize}
  \item 计算机一台 (Ubuntu 16.04)；
  \item MATLAB R2020a；
\end{itemize}
```

新增章节：在 `contents/` 下新建 `chapter6.tex`，在 `main.tex` 中添加一行 `\input{contents/chapter6.tex}` 即可。

## 项目结构

```
csu-auto-labreport-template/
├── csu-auto-labreport-template.cls   # 文档类（版式、几何、边框）
├── main.tex                          # 主编译入口
├── contents/
│   ├── info.tex                      # 个人/课程信息（每次报告都要改）
│   └── chapter1.tex ~ chapter5.tex   # 实验正文
├── fonts/                            # 随模板分发的中文字体（LFS）
├── figures/                          # 图片资源（如 csu-logo.jpeg）
├── previews/                         # README 展示用的样例 PDF 渲染图
└── README.md
```

## 排版规范速查

- **正文字体**：中文宋体小四号（12pt），西文 Times 系，固定行距 20pt。
- **一级节标题**：`\labsection{...}`，黑体三号，段前段后弹性间距。
- **二级节标题**：`\labsubsection{...}`，黑体小四号。
- **列表**：默认紧凑对齐，左边界与正文一致（由 `enumitem` 控制）。
- **表格**：已加载 `booktabs`（`\toprule`/`\midrule`/`\bottomrule`），行间距 1.38 倍。

## 贡献

这个模板是一个正在赶实验报告的大三老登不满于 Word 的抽象体验而随手使用 Agent 工具复刻并且微调的。

如有使用问题，欢迎提 Issue 或 Pull Request。

# License

MIT

# 致谢

灵感来源于 中南大学学术论文 LaTeX 模板 [csuthesis](https://github.com/disc0ver-csu/csu-thesis) 项目。
