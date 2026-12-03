# pkuthesis：北京大学学位论文 LaTeX 模板

[![License: LPPL 1.3c](https://img.shields.io/badge/license-LPPL%201.3c-blue.svg)](https://www.latex-project.org/lppl.txt)
[![Build](https://github.com/bcacdwk/pku_thesis/actions/workflows/build.yml/badge.svg)](https://github.com/bcacdwk/pku_thesis/actions/workflows/build.yml)
[![TeX Live 2023+](https://img.shields.io/badge/TeX%20Live-2023%2B-orange.svg)](https://www.tug.org/texlive/)
[![Engine: XeLaTeX](https://img.shields.io/badge/engine-XeLaTeX-green.svg)](https://tug.org/xetex/)

基于 `ctexbook` 的北京大学博士、硕士学位论文 LaTeX 模板，使用 XeLaTeX 编译，参考文献采用 GB/T 7714—2015 顺序编码制。

<p align="center">
  <img src="docs/preview-cover.png" width="32%" alt="封面">
  <img src="docs/preview-abstract.png" width="32%" alt="中文摘要">
  <img src="docs/preview-body.png" width="32%" alt="正文">
</p>

示例 PDF：[main.pdf](main.pdf)

> [!IMPORTANT]
> **关于本模板**
>
> 本模板以北京大学研究生院公开的 Word 格式模板为基准，逐项测量间距、提取格式后用 LaTeX 实现，主要借助 Claude Opus 5.5 与 Claude Opus 4.6 完成。具体格式严格参照 [`docs/`](docs/) 中的文件（清单见[学校文件](#学校文件)），这些文件下载自研究生院官网的材料下载页，当前版本提取于 2026 年 12 月：
>
> - 博士学位：<https://grs.pku.edu.cn/xwgz11/xwsy11/bsxw111/clxz09/index.htm>
> - 硕士学位：<https://grs.pku.edu.cn/xwgz11/xwsy11/ssxw111/clxz08/index.htm>
>
> 另有几份文件不在这两个页面上，只涉及答辩、学位申请与材料归档的流程，不作为本模板的格式依据：学位办公室编写的《研究生论文答辩和学位申请指南》（2019），以及院系内部的《博士研究生学位审批材料整理要求》《硕士毕业生材料清单》《学位论文校内门户相关操作指南（学生版）》。
>
> 学校文件如有更新，欢迎提交 PR。

> [!WARNING]
> **使用前请务必看清所在学院的要求**
>
> - 本模板由个人维护，为非官方模板，未经研究生院审定。
> - 作者本人是学术学位博士，对学术博士论文的格式核对得最多；专业学位博士和硕士同学请自行把握版式（`docs/` 中的格式模板与写作指南均由作者从研究生院官网下载，可以放心参考）。
> - 各学院的要求不尽相同，附加页材料、匿名评阅等方面差别尤其大；本模板也没有考虑涉密论文。
> - 因此，本模板只与研究生院的统一要求相符，不能作为各学院的严格参照。请大家务必自行核对所在学院的要求。
>
> 发现问题或 bug，欢迎提交 [issue](https://github.com/bcacdwk/pku_thesis/issues) 和 PR。我们会持续维护这个模板，方便今后的同学撰写学位论文；后续也会考虑与研究生院的老师沟通，同步维护这个 LaTeX 模板。

> [!CAUTION]
> **使用人工智能工具前，请先了解相关规定**
>
> 学位论文被认定为存在代写、剽窃、伪造等学术不端行为的，不授予学位或者撤销学位（《中华人民共和国学位法》第三十七条）。中国学位与研究生教育学会的指南规定：学位论文的核心论点和创新贡献须由本人提出并完成，不得使用人工智能工具实施或掩盖代写、剽窃、伪造等学术不端行为。
>
> - 不要让人工智能工具撰写论文正文或其中的章节、段落。
> - 不要用人工智能工具生成或修改实验数据、调研数据和计算结果。
> - 不要直接使用人工智能工具给出的参考文献，每一条都要找到原文核对。
> - 不要把涉密、敏感内容交给人工智能工具处理。
> - 不要隐瞒使用情况：保存对话记录与修改过程，按要求如实声明。
>
> 文献检索、语言润色、翻译、编程与排版代码等辅助用途，须经本人审核，建议使用前先与导师确认。截至 2026 年 12 月，未见北京大学公开发布学位论文使用人工智能工具的专门规定。相关法律法规与使用边界见 [docs/人工智能工具使用规范.md](<docs/人工智能工具使用规范.md>)；模板提供可选的[人工智能使用声明](#人工智能使用声明)页。

**适用范围**：本模板不支持英文学位论文，参考文献只实现顺序编码制、不支持著者-出版年制。涉密论文另见研究生院[博士学位材料下载页](https://grs.pku.edu.cn/xwgz11/xwsy11/bsxw111/clxz09/index.htm)上的《北京大学涉密学位论文申请审核表》《北京大学涉密学位论文保密协议》《北京大学确定密级和保密期限的通知》，以及写作指南第三章第 7 条（涉密学位论文应到保密办公室指定的地点装订）。

## 特性

- 按《北京大学研究生学位论文写作指南》（学位办公室，2014；下称写作指南）实现页面设置、各级标题、正文、页眉页脚、目录、图表与公式、脚注和参考文献的格式；写作指南未规定的细节参照研究生院的博士、硕士 Word 格式模板(2024)（下称 2024 Word 模板；[博士](<docs/博士研究生学位论文格式模板(2024).doc>)、[硕士](<docs/硕士研究生学位论文格式模板(2024).doc>)）。写作指南与 2024 Word 模板不一致的少数几处（如页码字号）跟随 2024 Word 模板；本模板自定的做法在示例第三章以“本模板”开头的脚注中说明。两份 Word 模板有意区分的只有三处：封面题名、偶数页页眉、英文摘要页导师行；硕士模板的目录仍为旧版五号字，本模板按写作指南排为小四号。
- 博士、硕士与匿名评审版用类选项切换，同一份源码即可生成。
- 格式集中在 `pkuthesis.cls` 中，内容文件只写内容。
- 仓库附带所需字体，在 macOS、Windows 与 Linux 上得到相同的字形。
- 提供中文定理环境、按章编号的算法与代码、中英文双语图表题、表注与资料来源。
- 提供可选的人工智能使用声明页，并整理了学位论文使用人工智能工具的相关规定。
- `latexmk main.tex` 一键编译；`check.py` 检查交叉引用、文献、插图和编译日志。

## 快速开始

### 获取模板

- 在仓库页面点击 **Use this template**，选择 **Create a new repository**，并把可见性设为 **Private**。论文在答辩、公开之前不宜放在公开仓库中；不要用 Fork，公开仓库的 Fork 也是公开的。新仓库会带上示例 `main.pdf` 与 GitHub Actions 工作流，处理方法见[常见问题](#常见问题)。
- 不用 git 时，点击 **Code**，选择 **Download ZIP**。

### 环境要求

- TeX Live 2023 或更新（已在 TeX Live 2026 上测试），完整安装；macOS 上安装 MacTeX。
- 使用 MiKTeX 时，在 MiKTeX Console 中开启自动安装缺失的宏包；MiKTeX 的 latexmk 需要 Perl，Windows 上需另行安装（如 Strawberry Perl）。推荐改用 TeX Live。
- 运行 `check.py` 需要 Python 3.7 或更新。

### 编译

在仓库根目录运行：

```sh
latexmk main.tex    # 编译，生成 main.pdf
latexmk -c          # 清理 .build/ 中的中间文件，保留 main.pdf
latexmk -C          # 同时删除 main.pdf 与 main.synctex.gz
```

latexmk 从当前目录读取项目配置 `.latexmkrc`，因此必须在仓库根目录运行；配置中指定了 XeLaTeX 与 BibTeX，中间文件放在 `.build/`。编译出错时 latexmk 会停止，不更新 `main.pdf`：错误信息见终端输出或 `.build/main.log`，也可以运行 `python3 check.py` 汇总（见[格式自查](#格式自查)）。

### Overleaf

不建议使用 Overleaf，请在本地编译。Overleaf 免费账户的编译时限为 10 秒（2025 年起），本模板完整编译需要多次运行 XeLaTeX 与 BibTeX，并加载 `fonts/` 中约 55 MB 的字体，免费账户很可能超时。

付费账户的编译时限更长，可以使用：

1. 在 GitHub 页面点击 **Code**，选择 **Download ZIP**；然后在 Overleaf 中点击 **New Project**，选择 **Upload Project**，上传该压缩包（含 `fonts/` 中的字体）。
2. 在 **Menu** 中把 Compiler 设为 **XeLaTeX**（Overleaf 默认为 pdfLaTeX，必须手动修改），TeX Live version 选 2023 或更新的版本。
3. Main document 设为 `main.tex`，点击 Recompile。

Overleaf 上不能运行 `check.py`；编译日志在 Recompile 旁的 **Logs and output files** 中查看。

### 编辑器

- **VS Code**：安装 LaTeX Workshop 扩展即可。仓库中的 `.vscode/settings.json` 把编译工具设为 latexmk，并且只把主文件（`%DOC%`）传给它：LaTeX Workshop 默认的 latexmk 参数带有 `-pdf` 与 `-outdir`，会覆盖 `.latexmkrc` 中的 XeLaTeX 与输出目录设置。保存时不自动编译，用 **LaTeX Workshop: Build LaTeX project** 命令编译。该文件还关闭了编辑器的“易混淆字符”高亮，否则全角标点都会被标出。
- **TeXstudio**：打开 Options 菜单中的 Configure TeXstudio，在 Build 页把 Default Compiler 设为 **XeLaTeX**，Default Bibliography Tool 设为 **BibTeX**。这种方式不经过 latexmk，中间文件留在源文件旁边（已被 `.gitignore` 忽略）。

## 写论文

动笔前建议先读写作指南（[docs/北京大学研究生学位论文写作指南.pdf](<docs/北京大学研究生学位论文写作指南.pdf>)）的第二章“论文主要部分的写法”，其中讲了语言表述以及题目、摘要、引言、各章、结论与展望的写法。

### 文件结构

```text
pku_thesis/
├── main.tex                    入口文件：类选项与各部分的顺序
├── main.pdf                    示例输出
├── pkuthesis.cls               文档类，全部格式定义
├── pkuthesis-numerical.bst     参考文献样式（基于 gbt7714 修改）
├── references.bib              参考文献数据库
├── check.py                    源码与编译日志自检脚本
├── .latexmkrc                  latexmk 配置
├── frontmatter/                前置部分
│   ├── cover.tex               封面信息，以及英文摘要页的题目、作者与导师
│   ├── copyright.tex           版权声明（学校固定文字）
│   ├── abstract-zh.tex         中文摘要与关键词
│   ├── abstract-en.tex         英文摘要与关键词
│   └── denotation.tex          主要符号对照表
├── chapters/                   正文
│   ├── chap01.tex              第一章 引言
│   ├── chap02.tex              第二章 LaTeX 写作示例与常用排版
│   ├── chap03.tex              第三章 格式详细要求（写作指南第一、三章的转录）
│   └── chap04.tex              第四章 结论与展望
├── backmatter/                 附录与后置部分
│   ├── appendix-a.tex          附录 A 参考文献著录规则及注意事项
│   ├── publications.tex        在学期间发表论文与申请专利情况
│   ├── acknowledgements.tex    致谢
│   ├── ai-statement.tex        人工智能使用声明（可选，默认不排）
│   └── originality.tex         原创性声明和使用授权说明（学校固定文字）
├── figures/                    图片：logo.pdf 为封面校徽，example-a.pdf、example-b.pdf 为示例插图
├── fonts/                      字体文件，见 fonts/README.md
├── docs/                       学校文件、人工智能工具使用规范（见下节）与预览图
├── .github/                    CI 工作流、Issue 与 Pull Request 模板
├── .vscode/settings.json       VS Code 配置
├── AGENTS.md                   给人工智能编程助手的说明
└── README.md  CHANGELOG.md  CONTRIBUTING.md  LICENSE  .gitignore  .gitattributes
```

各内容文件开头有简短说明。`copyright.tex` 与 `originality.tex` 是学校规定的固定文字，排版参数已经设好，不需要修改。

### 学校文件

`docs/` 中收录以下学校文件：

- [北京大学研究生学位论文写作指南.pdf](<docs/北京大学研究生学位论文写作指南.pdf>)：学位办公室 2014 年编写，是本模板的格式依据。第一章“内容及格式”与第三章“打印和装订要求”是格式要求，`chapters/chap03.tex` 是这两章的转录，其中带“非写作指南内容”标签的内容不属于写作指南；第二章是论文主要部分的写法；附录 A 是参考文献著录规则。
- [博士研究生学位论文格式模板(2024).doc](<docs/博士研究生学位论文格式模板(2024).doc>)、[硕士研究生学位论文格式模板(2024).doc](<docs/硕士研究生学位论文格式模板(2024).doc>)：博士、硕士 Word 格式模板，写作指南未规定的细节以它们为准。
- [博士学位论文匿名评阅论文封面(2024).doc](<docs/博士学位论文匿名评阅论文封面(2024).doc>)：研究生院博士学位材料下载页上的匿名评阅封面原件，见[匿名评审版](#匿名评审版)。
- [研究生提交抽评学位论文相关注意事项.pdf](<docs/研究生提交抽评学位论文相关注意事项.pdf>)：研究生院发布（博士学位材料下载页标注日期为 2020-01-10），规定抽评（匿名评阅）论文的组成与封面必填项。
- [版权声明.doc](<docs/版权声明.doc>)、[北京大学学位论文原创性声明和使用授权说明.doc](<docs/北京大学学位论文原创性声明和使用授权说明.doc>)：两份声明的单独文件，下载页标注“限重新申请学位使用”。文字与模板中的声明页相同；版式较旧，模板按 2024 Word 模板排版。
- [研究生论文答辩和学位申请指南-2019版.pdf](<docs/研究生论文答辩和学位申请指南-2019版.pdf>)：学位办公室 2019 年 10 月编写，不在研究生院材料下载页上。分申请学位的研究生、答辩秘书、教务老师、导师四部分说明答辩审批流程与学位管理系统的操作，附博士、硕士学位审批材料清单与常见问题。系统入口与流程以现行系统和院系通知为准；附录 6.1 的格式概述沿用较早的规定（如中文摘要 3000 字以内、装订后尺寸 285mm×205mm），与写作指南不一致，排版以写作指南为准。
- [博士研究生学位审批材料整理要求.doc](<docs/博士研究生学位审批材料整理要求.doc>)：院系内部的整理要求，不在研究生院材料下载页上，各院系版本可能不同；列出答辩后整理归档的纸质材料，见[提交终稿](#提交终稿)。
- [硕士毕业生材料清单.docx](<docs/硕士毕业生材料清单.docx>)：院系内部的硕士学位审批材料 A、B 档清单，各院系版本可能不同；标明申请答辩时须备齐的材料，见[提交终稿](#提交终稿)。
- [学位论文校内门户相关操作指南-学生版.pdf](<docs/学位论文校内门户相关操作指南-学生版.pdf>)：院系内部材料（2025 年），按预审、预答辩、延毕申请、外审/盲审、终版提交列出各环节在校内门户中的办理入口；其中的自查表、预审等要求属于该院系，各院系流程可能不同。
- `preview-*.png`：本文开头的预览图，由 `main.pdf` 生成。

此外，[人工智能工具使用规范.md](<docs/人工智能工具使用规范.md>) 是本模板整理的学位论文使用人工智能工具的相关法律、规章、指导性文件与使用边界，不是学校文件，见[人工智能使用声明](#人工智能使用声明)。

### 开始写作前删除的示例内容

- `chapters/` 中各章的示例文字；其中第二章（LaTeX 写作示例与常用排版）与第三章（格式详细要求）整章删除，并去掉 `main.tex` 中对应的 `\include`；
- 中英文摘要的示例段落；
- 附录 A（`backmatter/appendix-a.tex`）；不需要附录时，同时去掉 `main.tex` 中的 `\appendix` 与对应的 `\include`；
- `frontmatter/denotation.tex` 中的示例条目（启用符号表时）；
- `backmatter/publications.tex` 与 `backmatter/acknowledgements.tex` 中的示例；
- `backmatter/ai-statement.tex` 中的示例 `\aitool`（启用人工智能使用声明时按实际情况改写）；
- `references.bib` 中的示例条目；
- `figures/example-a.pdf`、`figures/example-b.pdf`。

### 封面与学位类型

在 `main.tex` 中选择学位：

```latex
\documentclass[doctor]{pkuthesis}   % 博士学位论文（默认）
\documentclass[master]{pkuthesis}   % 硕士学位论文
```

在 `frontmatter/cover.tex` 中填写封面字段（完整列表见[命令速查](#封面与摘要字段)）。学位类型用 `\cdegreetype{academic}`（学术学位，默认）或 `\cdegreetype{professional}`（专业学位）勾选。

### 匿名评审版

在类选项中加上 `anonymous`，可与 `doctor`、`master` 组合：

```latex
\documentclass[anonymous,doctor]{pkuthesis}
```

此时：

- `\makecover` 排版匿名评阅封面，显示中文题目、英文题目、一级学科、二级学科、论文编号、学位类型与日期；一级学科、二级学科与论文编号用 `\cfirstdiscipline`、`\cseconddiscipline`、`\cthesisnumber` 填写，留空时留白供手填；
- 英文摘要页只排英文题目，不排作者与导师；
- PDF 文档属性中不写作者；
- `main.tex` 通过 `\ifpkuanonymous` 跳过版权声明、在学期间发表论文与申请专利情况、致谢、原创性声明和使用授权说明。

研究生院《研究生提交抽评学位论文相关注意事项》（[docs/研究生提交抽评学位论文相关注意事项.pdf](<docs/研究生提交抽评学位论文相关注意事项.pdf>)）规定了抽评论文的组成，并要求必须使用匿名评阅封面，封面信息包含中英文题目、一级学科、二级学科、论文编号四项。论文编号在校内门户提交论文信息时由系统生成，以 L 开头。正文、附录中可能透露作者或导师身份的内容，需要自行检查。

研究生院只发布了博士版匿名评阅封面（[docs/博士学位论文匿名评阅论文封面(2024).doc](<docs/博士学位论文匿名评阅论文封面(2024).doc>)），模板按这份原件排版，底部说明文字照录原文。`master` 选项下按同一格式把“博士”换成“硕士”；硕士论文是否匿名评阅、用什么封面，以院系要求为准。

不修改 `main.tex` 也可以另外生成一份匿名版 `main-anonymous.pdf`（在 Windows 命令提示符中把单引号换成双引号）：

```sh
latexmk -usepretex='\PassOptionsToClass{anonymous}{pkuthesis}' -jobname=main-anonymous main.tex
```

### 主要符号对照表

`frontmatter/denotation.tex` 中只有一个 `pkudenotation` 环境：

```latex
\begin{pkudenotation}[2.5cm]    % 可选参数为符号列宽，默认 2.5cm
  \item[$\rho$] 流体密度
  \item[GaN]    氮化镓（gallium nitride）
\end{pkudenotation}
```

环境自动排出标题“主要符号对照表”，另起奇数页，有页眉与 PDF 书签，不列入目录（写作指南 1.5：“目录内容一般从第一章引言开始”）。说明文字为正文格式。写作指南 1.6 规定符号、缩略词较多时才设符号表，2024 Word 模板中也没有这一页，因此模板默认不排；需要时取消 `main.tex` 中 `\input{frontmatter/denotation}` 的注释。

### 图、表、公式

- 图题在图下、表题在表上，图、表、公式均按章编号（图 2.1、表 2.1、式 (2.1)），格式由模板设置。
- 正文中的 `tabular`、`longtable` 自动使用表格的字号与行距。
- 表头各栏目与表体字号相同（11pt）；需要与表体区分时，在各栏目前加 `\heiti` 排为黑体，如 `\heiti 类型 & \heiti 参数 \\`，全文统一。第二章与附录 A 的示例表格均为黑体表头。
- 双语题注：`\caption` 换成 `\bicaption{中文题名}{English title}`，英文题注另起一行，排为“Fig 2.1 English title”“Table 2.1 English title”。
- 表注：用 `threeparttable` 包住表格，表中用 `\tnote{a}` 标注，表下用 `tablenotes` 环境写注释。
- 资料来源：在 `table` 浮动体中的表格之后写 `\pkutablesource{资料来源：……}`；放在 `threeparttable` 内时与表格同宽。
- 算法用 algorithm2e 的 `algorithm` 环境，代码用 `lstlisting`，标题排为“算法 2.1”“代码 2.1”，按章编号。代码题格式与图表题相同；算法题排在算法顶部两条线之间，字号与算法正文相同，标签加粗。
- 向量等粗斜体符号用 `\bm{u}`，直立粗体用 `\mathbf{A}`。
- 脚注直接用 `\footnote{…}`，编号为带圈数字 ①②…，每页重新编号。
- 需要插图目录、表格目录时，取消 `main.tex` 中 `\listoffigures`、`\listoftables` 的注释；它们与目录一样有 PDF 书签，不列入目录。

第二章有这些用法的示例。

### 参考文献

模板使用 BibTeX 与 natbib，样式由文档类设置，`main.tex` 中只写 `\bibliography{references}`，不需要写 `\bibliographystyle`（写了会给出警告并被忽略）。写作指南允许顺序编码制和著者-出版年制两种标注方式（全文统一），本模板仅实现顺序编码制。

- `\cite{key}` 输出上标编号；序号作为句子成分（如“文献[3]指出”）或在图表标题中时，用 `\ucite{key}` 输出行内编号。
- 多次引用同一文献时只编一个序号，引文页码写在可选参数中，如 `\cite[15-17]{key}` 输出上标“[1]15-17”，页码在方括号外。
- 多位作者一律用 `and` 分隔，中文作者同样如此；超过 3 位作者时自动输出“等”或“et al.”。
- 著者姓名按 bib 中的大小写输出；需要保留大小写的专有名词、缩写在标题中用大括号保护，如 `{Couette}`。
- 中国著者的汉语拼音姓名按写作指南附录 A.4.4(4)“名字不能缩写”著录全名，姓全大写，如“HE Kaiming”。GB/T 7714—2015 允许把名缩写为首字母，本模板按写作指南。在 bib 中把每个拼音姓名整体放进一对大括号，如 `author = {{HE Kaiming} and {ZHANG Xiangyu}}`，输出为“HE Kaiming, ZHANG Xiangyu”；不加大括号时，名会被样式缩写为首字母。
- 各类文献的写法见附录 A 与 `references.bib` 开头的注释。

### 章节、附录与后置部分

- 正文：每章一个文件，以 `\chapter{<章标题>}` 开头，放在 `chapters/` 中，在 `main.tex` 的 `\mainmatter` 之后用 `\include` 引入；章编号自动为第一章、第二章…
- 附录：每个附录一个文件，以 `\chapter{<附录标题>}` 开头，在 `main.tex` 的 `\appendix` 之后用 `\include` 引入；编号自动为附录 A、附录 B…，图表编号为图 A.1、表 B.1 等。
- 后置部分：在 `main.tex` 的 `\backmatter` 之后用 `\include` 引入，文件以 `\chapter{<名称>}` 开头；这些章不编号，自动列入目录，并设置页眉与 PDF 书签。

### 在学期间成果

写作指南 1.10 规定，在学期间发表的论文等成果可以放在附录之后、致谢之前，发表论文列表同参考文献列表格式；学校没有规定这一部分的标题，模板写作“在学期间发表论文与申请专利情况”，分发表的论文与申请及授权的专利两节。`backmatter/publications.tex` 中的列表使用 `pkupublications` 环境：

```latex
\begin{pkupublications}
  \item \textbf{张三}, 李四. 某某材料的结构调控[J]. 某某学报, 2026, 41(3): 123-132.
\end{pkupublications}
```

条目编号为 [1]、[2]…，每个环境从 1 开始，版式与参考文献表相同；本人姓名加粗。

### 人工智能使用声明

中国学位与研究生教育学会《规范研究生学位论文与实践成果中人工智能工具使用指南》（2026）第七条要求，使用人工智能工具的，应在学位论文中主动出具“人工智能使用声明”，原则上包括工具的名称、版本号、官方网址、具体用途、具体环节、参数设置、验证过程等信息。目前未见北京大学统一要求这份声明，模板默认不排。院系或导师有要求，或者自愿出具时：

1. 在 `backmatter/ai-statement.tex` 中，每个工具写一条：

   ```latex
   \aitool[<参数设置>]{<名称、版本号与官方网址>}{<使用环节与具体用途>}{<验证过程>}
   ```

   没有可设置的参数时，省略方括号中的参数设置；网址中的 `%` 与 `#` 写作 `\%` 与 `\#`。没有使用任何生成式人工智能工具时，删去全部 `\aitool`，`\makeaistatement` 排出“未使用人工智能工具声明”；
2. 在 `main.tex` 中取消 `\include{backmatter/ai-statement}` 的注释。

声明页排在致谢与原创性声明之间，标题另起奇数页并列入目录，版式同原创性声明页；声明文字依据随学会指南发布的声明参考模板。学会指南第二条所称的人工智能工具，包括能够对代码进行生成、改写的工具；用人工智能工具编写或调试 LaTeX 排版代码、绘图脚本的，应如实登记。需要手签时，与原创性声明一样，可以用签字扫描件替换生成的页面（见[提交终稿](#提交终稿)）。相关规定与使用边界见 [docs/人工智能工具使用规范.md](<docs/人工智能工具使用规范.md>)。

### 提交终稿

本节依据研究生院《关于研究生提交终版学位论文的通知》（2026 年 6 月毕业批次）。该通知每批次重新发布，要求可能变化，提交时以当期通知和院系通知为准。写作指南（2014）与通知不一致之处，以当期通知为准：例如写作指南第三章脚注要求电子版“除不用签字外，内容应和纸质版完全一致”，而通知要求电子版只含论文主体，签字材料作为附件另行上传。

模板默认在致谢之后排出未签字的原创性声明和使用授权说明，与写作指南和 2024 Word 模板一致。启用[人工智能使用声明](#人工智能使用声明)时，声明页排在致谢与原创性声明之间；当期通知没有列入这份声明，是放入论文主体还是作为附件、是否需要手签，以院系要求为准。

**电子版论文主体**：从封面到致谢，在校内门户上传到研究生院的学位论文提交系统。生成这一版时，注释掉 `main.tex` 中的 `\include{backmatter/originality}`。

**附件**：通知要求的材料如下：

- 博士：《学位论文原创性声明和使用授权说明》《学位论文答辩委员会名单》《博士学位论文答辩委员会决议书》《提交终版学位论文承诺书》；
- 硕士：《学位论文原创性声明和使用授权说明》《提交终版学位论文承诺书》。

原创性声明、答辩委员会名单与承诺书从校内门户的“打印学位审批材料”下载；原创性声明须有本人和导师签字，承诺书须有本人签字。各项材料（原创性声明、承诺书用签字后的扫描件）合并为一个 PDF（建议按通知所列顺序），另交图书馆的学位论文提交系统，不经过 LaTeX。

**纸本**：包含论文主体和附件两部分。附件是否用手签原件、是否奇数页另起、是否列入目录，以院系要求为准。院系要求整本合排时，用签字扫描件替换生成的声明页并保留目录项：扫描件放入 `figures/`，在 `main.tex` 中注释掉 `\include{backmatter/originality}`，并取消其后三行的注释：

```latex
  \cleardoublepage\phantomsection
  \addcontentsline{toc}{chapter}{北京大学学位论文原创性声明和使用授权说明}
  \includepdf[pages=-]{figures/originality-signed.pdf}
```

`\includepdf` 插入的页面不带页眉页码；其余附件需要一并合排时，同样用 `\includepdf` 依次插入。

**归档材料**：答辩后整理归档的纸质材料以院系要求为准，可参考 [docs/博士研究生学位审批材料整理要求.doc](<docs/博士研究生学位审批材料整理要求.doc>) 与 [docs/硕士毕业生材料清单.docx](<docs/硕士毕业生材料清单.docx>)（见[学校文件](#学校文件)）。按这两份文件，与论文有关的有三点：原创性声明需另签一份手签原件归档（博士由本人和导师签字，硕士清单只写本人签字）；博士的答辩委员会决议书须为原件归档；硕士提交答辩后的材料时，同时交最终版论文 1 本。

**封面纸色**：装订时按学位选用，博士青绿色，同等学力硕士黄绿色，其他硕士黄色（写作指南 1.1）。

### 院系补充要求

英文内封：写作指南 1.1 写明“如需英文内封的，可以紧接中文封面之后，项目内容和中文封面内容一致”，但学校没有统一的版式，模板因此不提供。院系有要求时按院系的样式制作，可以用 `\includepdf` 插入。

## 编译加速

- **草稿模式**：`\documentclass[draft,doctor]{pkuthesis}`。图片显示为占位框，超出版心的行在右侧标出黑条，hyperref 进入草稿模式（不生成书签和链接），编译更快；日志中的 “Draft mode on” 属于正常提示。
- **只编译部分章节**：在 `main.tex` 中启用 `\includeonly{chapters/chap02}`，多个章节用逗号分隔，不写 `.tex`。正文、附录与后置部分用 `\include` 引入，可以被排除；前置部分用 `\input` 引入，总是参与编译。启用前先完整编译一次，被排除部分的交叉引用沿用上次的结果，其页面与书签不出现在 PDF 中。定稿前恢复注释并重新完整编译。
- **持续编译**：`latexmk -pvc main.tex` 在文件保存后自动重新编译。

## 命令速查

### 类选项

| 选项 | 作用 |
|---|---|
| `doctor`（默认） | 博士学位论文：封面“博士研究生学位论文”，偶数页页眉“北京大学博士学位论文” |
| `master` | 硕士学位论文：以上文字中的“博士”换为“硕士”；英文摘要页导师行为 Directed by |
| `anonymous` | 匿名评审版（见[匿名评审版](#匿名评审版)），可与 `doctor`、`master` 组合 |
| `draft` | 草稿模式（见[编译加速](#编译加速)） |
| `oneside`、`openany`、`10pt`、`11pt`、`fontset=…`、`zihao=…` | 给出警告后忽略：本模板固定为双面排版、各章及各部分从奇数页开始、正文小四号，字体由模板配置 |

其他选项传给 `ctexbook`。双面排版与正文小四号依据写作指南（第三章：除封面和原创性声明外双面打印；1.7.2：正文小四号）；写作指南只要求每部分另起一页，从奇数页开始是本模板的做法。

### 封面与摘要字段

在 `frontmatter/cover.tex` 中填写，`cover.tex` 末尾的 `\makecover` 排版封面。

| 命令 | 内容 |
|---|---|
| `\ctitlefirstline{…}`、`\ctitlesecondline{…}` | 中文题目，分两行；第二行可省略。每行不超过 11 个字，超出时该行折行，编译给出警告。也用作匿名封面的中文题目与 PDF 标题 |
| `\caffiliation{…}`、`\csubject{…}`、`\cauthor{…}`、`\cnumber{…}`、`\cresearchfield{…}`、`\csupervisor{…}` | 院系、专业、姓名、学号、研究方向、导师；未填写时封面仍显示标签与下划线。每项不超过 13 个汉字，超出时编译给出警告 |
| `\cassosupervisor{…}`、`\ccosupervisor{…}` | 副导师、联合导师；填写后封面增加一行“副指导教师：”“联合导师：”；每项不超过 13 个汉字，超出时编译给出警告 |
| `\cdegreetype{academic}`、`\cdegreetype{professional}` | 勾选“学术学位”（默认）或“专业学位”，正式封面与匿名封面共用 |
| `\cdate{<年>}{<月>}` | 汉字年份与月份，如 `\cdate{二〇二七}{五}` |
| `\cfirstdiscipline{…}`、`\cseconddiscipline{…}`、`\cthesisnumber{…}` | 一级学科、二级学科、论文编号，只在匿名封面上显示 |
| `\etitle{…}`、`\esubject{…}`、`\eauthor{…}`、`\esupervisor{…}` | 英文摘要页的题目、专业、作者、导师；导师行博士排为 “Supervised by …”，硕士排为 “Directed by …” |
| `\eassosupervisor{…}`、`\ecosupervisor{…}` | 英文摘要页的副导师、联合导师，填写后各增加一行 |

摘要内容在 `frontmatter/abstract-zh.tex`、`abstract-en.tex` 中用 `\chineseabstract{…}`、`\chinesekeywords{…}`、`\englishabstract{…}`、`\englishkeywords{…}` 填写，`main.tex` 中的 `\makeabstract` 排版中英文摘要页，关键词自动置于页面底部，标签分别为“关键词：”和“KEY WORDS:”。

### 命令与环境

| 名称 | 说明 |
|---|---|
| `\ifpkuanonymous … \else … \fi` | `anonymous` 选项下为真；`main.tex` 用它跳过含身份信息的部分 |
| `pkudenotation` 环境 | 主要符号对照表，见[主要符号对照表](#主要符号对照表) |
| `pkupublications` 环境 | 在学期间成果列表，见[在学期间成果](#在学期间成果) |
| `\aitool[<参数设置>]{<工具>}{<环节与用途>}{<验证过程>}`、`\makeaistatement` | 登记所用的人工智能工具、排出人工智能使用声明，见[人工智能使用声明](#人工智能使用声明) |
| `\bicaption{<中文>}{<英文>}` | 中英文双语题注 |
| `threeparttable`、`tablenotes` 环境，`\tnote{a}` | 表注 |
| `\pkutablesource{…}` | 表下的资料来源：宋体五号，单倍行距，段前 6 磅 |
| `\includepdf[…]{…}` | 插入 PDF 页面（pdfpages 宏包） |
| `\ucite{key}` | 行内引用编号，如“文献[3]” |
| `\bm{…}` | 粗斜体数学符号 |
| `\pkuemptybox` | 空心方框（与封面勾选框画法相同），尺寸随当前字号 |
| `\yellowmark{…}`、`\yellowmarkpar{…}` | 黄色高亮（行内、整段），用于在草稿中标出待改内容，正式论文中应删除（`python3 check.py` 会逐条列出） |
| `pkudeclarationpage` 环境 | 固定声明页：`\begin{pkudeclarationpage}[<行距>]`，默认 20pt；环境内字号、行距、缩进与段距固定 |
| `pkudeclaration` 页面样式 | 有页眉、无页码，用于原创性声明页 |
| `\pkudisablebodytableformat` | 在当前编组内关闭正文表格的自动格式，用于自行排版的非正文表格 |
| `\typetext` | 正文格式（小四号宋体，固定行距 20 磅，首行缩进 2 字）；正文默认即为此格式，局部改过字号后可用它恢复 |

其余 `\type…` 格式命令见 [CONTRIBUTING.md](CONTRIBUTING.md)。

### 定理环境

| 环境 | 名称 | 编号 |
|---|---|---|
| `definition` `proposition` `assumption` `lemma` `remark` `theorem` `axiom` `corollary` `exercise` | 定义、命题、假设、引理、注、定理、公理、推论、练习 | 共用一个计数器，按章编号，如“定理 2.1” |
| `example` | 例 | 按章编号，结尾为空心方块 □ |
| `proof` | 证明 | 不编号，标签为“证明：”，结尾为实心方块 ■ |

模板用 ntheorem 实现定理环境，不要再加载 amsthm，也不要重复定义 `proof`、`remark` 等已有环境。在导言区用 `\newtheorem` 新建的环境与内置环境样式相同。

### 中文字体

中文字体命令同时切换配对的西文字体，同一段文字中的汉字与西文、数字风格一致。

| 命令 | 中文 + 西文 | 用途 |
|---|---|---|
| `\songti` | 宋体 SimSun + Times New Roman | 正文默认字体 |
| `\heiti` | 黑体 SimHei + Arial | 各级标题、目录中的章标题行、定理标签、封面标签 |
| `\fangsong` | 仿宋 FangSong + Times New Roman | 封面信息栏、匿名评阅封面；`\texttt{中文}` 中的汉字 |
| `\kaiti` | 楷体 KaiTi + Times New Roman | `\textit{中文}`、`\emph{中文}` 自动使用楷体 |
| `\songtibf{…}`、`\heitibf{…}`、`\fangsongbf{…}`、`\kaitibf{…}` | 对应字体的粗体 | 这些中文字体没有粗体字形，粗体由 FakeBold 合成 |

## 字体

仓库在 `fonts/` 中附带 Times New Roman、Arial 与宋体、黑体、楷体、仿宋共 12 个字体文件，不需要另装字体。缺少文件时模板会改用系统中的同名字体并给出警告，系统中也没有时报错停止。数学字体与等宽字体由 TeX 发行版提供。

这些字体随 Microsoft Windows 提供，版权分别归 Monotype 与北京中易电子，不在本仓库许可证范围内。其授权只允许在文档中嵌入与打印；本仓库附带它们未获权利人授权，仅供非营利、非商业的学术论文写作自用。权利人提出要求时，将立即删除。加载规则、文件清单与校验值见 [fonts/README.md](fonts/README.md)。

## 格式自查

```sh
python3 check.py            # 静态检查，并读取上次编译的 .build/main.log
python3 check.py --build    # 先运行 latexmk main.tex，再检查
python3 check.py --no-log   # 只做静态检查
```

Windows 上可用 `py check.py`。脚本从 `main.tex` 出发，只检查经 `\input`、`\include` 实际引入的文件，注释掉的内容与 `\iffalse … \fi`（或到同层的 `\else`）之间的内容不参与检查。

计入问题数的检查项：

- `\input`、`\include` 的 tex 文件是否存在、是否为 UTF-8 编码（不是时指出文件名，提示另存为 UTF-8）；
- 未定义的交叉引用、重复定义的 label；
- `\bibliography` 列出的 bib 文件是否存在、是否为 UTF-8 编码，条目的键后是否误用全角逗号，引用的 key 是否存在，bib 中是否有重复的 key（不区分大小写）；
- 找不到文件的插图（`\includegraphics`、`\includepdf`），插图目录取各文件中 `\graphicspath` 所列的目录，都没有时为 `figures/`；
- 编译日志中的错误、缺字（字体中没有该字符）、未定义引用、重复 label、缺失文件，以及 bibtex 的警告与错误，相同的只计一次。

文件路径用 `\` 分隔目录（如 `chapters\chap01`）时，报告为找不到文件，并提示改用 `/`。

只作提示、不计入问题数的项目：源文件中的 `\yellowmark`、`\yellowmarkpar` 与红字；图片目录中未被插入的图片与非图片文件；编译日志中的 Overfull、字体替换与 pkuthesis 的警告（如封面字段超宽、改用系统字体、`\bibliographystyle` 被忽略）；全文还没有 `\cite` 时 bibtex 的 “I found no \citation commands”（列在“参考文献表（仅提示）”下，不影响退出码）。

退出码：0 表示未发现问题；1 表示发现问题或编译失败；2 表示脚本自身出错或用法错误。

## 常见问题

**参考文献工具应该选什么？** 选 BibTeX。模板使用 BibTeX 与 natbib，不是 biblatex 与 biber。

**用 pdfLaTeX 编译时报错。** 模板只支持 XeLaTeX，其他引擎会给出一条错误并停止。把编辑器的编译器设为 XeLaTeX，或在仓库根目录运行 `latexmk main.tex`。

**在其他目录运行 latexmk 时找不到 `pkuthesis.cls`。** latexmk 只读取当前目录中的 `.latexmkrc`。在其他目录运行 `latexmk 路径/main.tex`（加 `-cd` 也一样）时不会读取这份配置，latexmk 改用 LaTeX 编译，报错 ``File `pkuthesis.cls' not found`` 或“本模板需要用 XeLaTeX 编译”。先进入仓库根目录（`main.tex` 所在目录）再运行 `latexmk main.tex`。

**加载宏包时报错。** 文档类已加载常用宏包（见 `pkuthesis.cls` 第三部分与第二十二部分）。不带选项重复加载已有的宏包不会出错，但以下宏包或写法会冲突：

| 不要写 | 原因 | 替代写法 |
|---|---|---|
| `\usepackage[colorlinks]{hyperref}` 等带选项加载 hyperref | 文档类已加载 hyperref，再次带选项加载报 “Option clash” | 在导言区用 `\hypersetup{…}` 修改，如 `\hypersetup{colorlinks, linkcolor=blue, citecolor=blue, urlcolor=blue}` |
| `\usepackage[numbers,sort&compress]{natbib}` 等带选项加载 natbib；`cite`、`biblatex` | 文档类通过 gbt7714 加载了 natbib 并设置了引用格式 | 直接用 `\cite`、`\ucite`，见[参考文献](#参考文献) |
| `subfigure`、`subfig` 宏包 | 文档类已加载 subcaption，这两个宏包与之冲突 | subcaption 的 `subfigure` 环境，第二章有示例 |
| `algorithm`、`algpseudocode` 宏包 | 文档类已加载 algorithm2e；`algorithm` 宏包与之冲突，报 `\listofalgorithms already defined`，`algpseudocode` 通常与它配套使用 | algorithm2e 的 `algorithm` 环境与写法，第二章有示例 |
| `amsthm` 宏包 | 文档类用 ntheorem 实现定理环境 | 内置的定理环境，或在导言区用 `\newtheorem` 新建，见[定理环境](#定理环境) |

**写了 `\bibliographystyle` 后出现警告。** 参考文献样式由文档类设置，`main.tex` 中的 `\bibliographystyle{…}` 会被忽略并给出警告，删去这一行即可。

**还没有引用文献时 BibTeX 报告 “I found no \citation commands”。** 正文中还没有 `\cite` 时，BibTeX 给出这条信息，参考文献表只有标题、没有条目，PDF 照常生成。`check.py` 把它列在“参考文献表（仅提示）”下，不计入问题数，不影响退出码；写出第一条引用并重新编译后即消失。

**bib 条目有误时第一次编译没有生成 PDF。** bib 文件有语法错误（如漏写逗号、大括号不配对、键后误用全角逗号）时，BibTeX 报错，latexmk 随即停止，不生成或不更新 `main.pdf`。出错的行号见终端输出或 `.build/main.blg`，`python3 check.py` 也会列出；改正后重新编译。

**封面题目排成了三行，或编译时提示封面某栏超宽。** 封面题目每行不超过 11 个字，信息栏每项不超过 13 个汉字，超出时该栏折行并给出警告。把题目的一部分移到 `\ctitlesecondline`，或缩短内容。

**用 Use this template 创建的仓库里有 `main.pdf` 和 GitHub Actions。** 新仓库继承了模板的示例 `main.pdf` 与 CI 工作流（`.github/workflows/`），每次推送都会在 GitHub Actions 上编译；私有仓库会因此消耗账户的 Actions 分钟数。不需要时删除 `.github/workflows/` 目录。`main.pdf` 也受版本控制，每次提交都会把新生成的 PDF 存入历史；不需要时运行 `git rm --cached main.pdf`，并在 `.gitignore` 中加入一行 `/main.pdf`。

**可以直接输入 ①② 吗？** 可以。①–⑩、⑴–⒇、⒈–⒛ 由宋体排出；⑪–⑳ 在宋体中没有字形，输入后会缺字，`check.py` 会在“缺字”一项中报告。

**为什么有些页面完全空白？** 论文双面打印，本模板让各章及各部分从奇数页开始（写作指南只要求每部分另起一页），为此插入的空白页不印页眉和页码，属于正常现象。

**打印时尺寸不对。** 在打印对话框中选择“实际大小”（或缩放 100%），不要选“适合页面”。

**EPS 图片编译很慢。** EPS 需要在每次编译时经 Ghostscript 转换，预先用 `epstopdf` 转成 PDF 可以加快编译。

**Windows 上第一次编译很久没有进展。** XeLaTeX 首次运行时要建立字体缓存，可能需要几分钟，之后的编译不受影响。

**项目路径可以含空格或中文吗？** 可以，在 macOS 上测试过含空格和中文的路径，编译与 `check.py` 均正常。

**缺少字体时报错或警告。** `fonts/` 中缺少文件、系统中装有同名字体时，模板改用系统字体并给出警告，系统字体的版本可能不同，字形可能与预期不一致；系统中也没有时报错。按提示把缺少的文件放回 `fonts/`，或在系统中安装同名字体，见 [fonts/README.md](fonts/README.md)。

**怎样更新到新版模板？** 查看 [CHANGELOG.md](CHANGELOG.md) 中的用法变化，用新版的 `pkuthesis.cls`、`pkuthesis-numerical.bst` 替换论文中的同名文件，然后完整编译一次。

## 参与贡献

欢迎通过 Issue 与 Pull Request 反馈问题、提交改进，开发流程与约定见 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 致谢

本模板由北京大学工学院的学位论文 LaTeX 模板重写而来。工学院模板的源头为潘颖（2004–2005）的北大模板，其前身是王磊（BaconChina，2002–2004）的清华大学模板和王天舒（2002）的西安交通大学模板；2014–2024 年间工学院模板历届同学的修订见 [CHANGELOG.md](CHANGELOG.md)。示例中的格式说明（`chapters/chap03.tex`、`backmatter/appendix-a.tex` 中的注意事项）沿用自学校文件与工学院模板，`chap03.tex` 中沿用自工学院模板的内容以“非写作指南内容”标签标出。

模板设计参考：

- [pkuthss](https://github.com/CasperVector/pkuthss)：北京大学学位论文 LaTeX 模板
- [thuthesis](https://github.com/tuna/thuthesis)：清华大学学位论文模板
- [ustcthesis](https://github.com/ustctug/ustcthesis)：中国科学技术大学学位论文模板（人工智能使用声明页）

## 许可证

```text
Copyright (C) 2025-2026 邵瀚雍 (Hanyong Shao)

This work may be distributed and/or modified under the
conditions of the LaTeX Project Public License, either version 1.3c
of this license or (at your option) any later version.
The latest version of this license is in
  https://www.latex-project.org/lppl.txt
and version 1.3c or later is part of all distributions of LaTeX
version 2008 or later.

This work has the LPPL maintenance status `maintained'.

The Current Maintainer of this work is 邵瀚雍 (Hanyong Shao).
```

LPPL 1.3c 全文见 [LICENSE](LICENSE)。本作品由以下文件组成，下文所列的第三方内容除外：`pkuthesis.cls`、`main.tex`、`references.bib`、`check.py`、`.latexmkrc`、`README.md`、`CHANGELOG.md`、`CONTRIBUTING.md`、`fonts/README.md`，`frontmatter/`、`chapters/`、`backmatter/` 中的 `.tex` 文件，`.github/` 中的文件、`.vscode/settings.json`、`.gitignore`、`.gitattributes`，以及 `figures/example-a.pdf`、`figures/example-b.pdf`。

LPPL 只约束本模板；用本模板撰写的论文内容不受 LPPL 约束。

第三方内容：

- `pkuthesis-numerical.bst`：Zeping Lee 的 `gbt7714-numerical.bst` 的修改版，按 LPPL 1.3c 分发，修改说明见文件头。
- `figures/logo.pdf`（北京大学校徽），以及 `docs/` 中的学校文件（见[学校文件](#学校文件)）：版权归北京大学。
- `chapters/chap03.tex` 转录的写作指南条文，`frontmatter/copyright.tex` 与 `backmatter/originality.tex` 的声明文字，`pkuthesis.cls` 中匿名评阅封面底部的说明文字，以及取自 2024 Word 模板的 `chapters/chap01.tex` 示例正文与 `backmatter/acknowledgements.tex` 示例致谢：版权归北京大学。
- `chapters/chap03.tex` 中带“非写作指南内容”标签的内容、`backmatter/appendix-a.tex` 中的注意事项，以及 `CHANGELOG.md` 中北京大学工学院学位论文模板的历史记录：沿用自工学院模板，版权归工学院模板的历届维护者。
- `fonts/` 中的字体文件：随 Microsoft Windows 提供，版权分别归 Monotype 与北京中易电子。其授权只允许在文档中嵌入与打印；本仓库附带它们未获权利人授权，仅供非营利、非商业的学术论文写作自用，权利人提出要求时将立即删除。见 [fonts/README.md](fonts/README.md)。
- `main.pdf` 与 `docs/preview-*.png`：由上述文件编译生成的示例输出。
