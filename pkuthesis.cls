%%
%% pkuthesis.cls — 北京大学博士/硕士学位论文 LaTeX 文档类
%%
%% Copyright (C) 2025-2026 邵瀚雍 (Hanyong Shao)
%%
%% This work may be distributed and/or modified under the
%% conditions of the LaTeX Project Public License, either version 1.3c
%% of this license or (at your option) any later version.
%% The latest version of this license is in
%%   https://www.latex-project.org/lppl.txt
%% and version 1.3c or later is part of all distributions of LaTeX
%% version 2008 or later.
%%
%% This work has the LPPL maintenance status `maintained'.
%% The Current Maintainer of this work is 邵瀚雍 (Hanyong Shao).
%%
%% 本文档类在北京大学工学院学位论文模板的基础上重写，历史沿革见 CHANGELOG.md；
%% 作品范围与第三方内容见 README.md。
%%
%% 版式依据（均见 docs/）：《北京大学研究生学位论文写作指南》（学位办公室，2014；
%% 注释中简称“写作指南”），写作指南未规定的细节参照研究生院的博士、硕士 Word 格式
%% 模板(2024)（注释中简称“2024 Word 模板”）。
%%
%% 使用方法：
%%   \documentclass[doctor]{pkuthesis}   % 博士学位论文（默认）
%%   \documentclass[master]{pkuthesis}   % 硕士学位论文
%%   其他选项见第一部分。
%%
%% 编译：latexmk main.tex（配置见 .latexmkrc）
%%

\NeedsTeXFormat{LaTeX2e}[2022/11/01]
\ProvidesClass{pkuthesis}[2026/12/03 v1.1.0 Peking University thesis class]


%% ============================================================
%%   第一部分：选项声明与处理
%% ============================================================
%%
%% 可用选项：
%%   doctor     — 博士学位论文（默认）
%%   master     — 硕士学位论文
%%   anonymous  — 匿名评审版：\makecover 排匿名评阅封面，英文摘要页不排作者
%%                与导师，PDF 元数据不写作者；可与 doctor、master 组合
%%   oneside、openany、10pt、11pt、fontset=…、zihao=… 与本模板的固定版式冲突，
%%   给出警告后忽略；其余选项（如 draft）透传给 ctexbook 文档类。双面版式与正文
%%   小四号字依据写作指南，各部分从奇数页开始是本模板的做法（见第二部分）。
%%

\newif\ifpku@doctor
\pku@doctortrue
\newif\ifpku@anonymous

\DeclareOption{doctor}{\pku@doctortrue}
\DeclareOption{master}{\pku@doctorfalse}
\DeclareOption{anonymous}{\pku@anonymoustrue}

\newcommand{\pku@ignoreoption}[1]{%
  \ClassWarningNoLine{pkuthesis}{#1，已忽略选项 \CurrentOption}%
}
\DeclareOption{oneside}{\pku@ignoreoption{本模板按双面打印排版}}
\DeclareOption{openany}{\pku@ignoreoption{本模板让各章及各部分从奇数页开始}}
\DeclareOption{10pt}{\pku@ignoreoption{本模板正文固定为小四号字}}
\DeclareOption{11pt}{\pku@ignoreoption{本模板正文固定为小四号字}}

% \pku@ifoptionkey{<键名>}{<是>}{<否>}：当前选项是否形如“<键名>=…”
\newcommand{\pku@ifoptionkey}[1]{%
  \@expandtwoargs\in@{,#1=}{,\CurrentOption}%
  \ifin@\expandafter\@firstoftwo\else\expandafter\@secondoftwo\fi
}
\DeclareOption*{%
  \pku@ifoptionkey{fontset}{\pku@ignoreoption{字体由本模板配置}}{%
    \pku@ifoptionkey{zihao}{\pku@ignoreoption{本模板正文固定为小四号字}}{%
      \PassOptionsToClass{\CurrentOption}{ctexbook}}}%
}
\ProcessOptions\relax

% 只读条件，供 main.tex 在匿名评审版中跳过含身份信息的部分
\let\ifpkuanonymous\ifpku@anonymous

% 学位名称（用于封面、页眉与 PDF 元数据）
\newcommand{\pku@degree@name}{\ifpku@doctor 博士\else 硕士\fi}


%% ============================================================
%%   第二部分：加载基础文档类
%% ============================================================
%%
%% ctexbook 提供中文排版支持，在 XeLaTeX 下加载 xeCJK 与 fontspec；本文档类的
%% 字体配置依赖二者，因此只支持 XeLaTeX。fontset=none 表示不使用 ctex 预设的
%% 字体方案，由本文档类自行配置字体。
%% twoside 对应写作指南第三章“除封面和原创性声明外，双面打印”。写作指南要求“每部分
%% 从新的一页开始”，本模板用 openright 让每个 \chapter 从奇数页开始。
%%

\ifdefined\XeTeXrevision\else
  \ClassError{pkuthesis}{%
    本模板需要用 XeLaTeX 编译：请在仓库根目录运行 latexmk main.tex，\MessageBreak
    或把编辑器的编译器设为 XeLaTeX%
  }{编译配置见 .latexmkrc。}%
  \expandafter\@@end
\fi

\LoadClass[12pt, a4paper, openright, twoside, fontset=none]{ctexbook}


%% ============================================================
%%   第三部分：宏包加载
%% ============================================================
%%
%% gbt7714 与 hyperref 在第二十二部分最后加载，其余宏包在此加载。
%%

% --- 基础排版 ---
\RequirePackage{graphicx}                         % 图片插入
\RequirePackage{xcolor}                           % 颜色支持

% --- 页面布局 ---
% 写作指南 1.11“页面设置”：上边距 3.0cm，下边距 2.5cm，左右页边距 2.6cm，
% 页眉距边界 2.0cm，页脚距边界 1.75cm。
%   页眉：headheight + headsep = 3.0cm − 2.0cm = 1cm；页眉线位于页眉区底边，
%         headheight 取 14.6pt，使页眉文字与页眉线的位置同 2024 Word 模板
%   页脚：footskip = 2.5cm − 1.75cm = 0.75cm，即页码基线距纸边 1.75cm
\RequirePackage[
  a4paper,
  left=2.6cm,
  right=2.6cm,
  top=3.0cm,
  headheight=14.6pt,
  headsep=13.85pt,
  bottom=2.5cm,
  footskip=0.75cm,
  footnotesep=0.6cm
]{geometry}

% --- 数学公式 ---
\RequirePackage{amsmath}                          % AMS 数学环境
\RequirePackage{unicode-math}                     % OpenType 数学字体
% 数学字体由 TeX 发行版提供，按文件名加载。
\setmathfont{texgyretermes-math.otf}              % Times 风格 OpenType 数学字体
% \mathcal、\mathscr 取 XITS Math 的字母：\mathcal 用其 StylisticSet=1 的花体，
% 与 \mathscr 的手写体区分开。
\newcommand{\pku@setxitsmath}[2]{%
  \setmathfont{XITSMath-#1.otf}[#2]%
}
\pku@setxitsmath{Regular}{range={cal}, StylisticSet=1}
\pku@setxitsmath{Regular}{range={scr}}
\pku@setxitsmath{Bold}{range={bfcal}, StylisticSet=1}
\pku@setxitsmath{Bold}{range={bfscr}}
% \bm 排粗斜体（用于矢量），数字排粗直立体，运算符等符号不加粗；直立粗体用 \mathbf
\providecommand{\bm}[1]{\symbfup{\symbfit{#1}}}

% --- 定理环境 ---
% amsmath 选项与 amsmath 共存；thmmarks 启用定理结尾 QED 标记
\RequirePackage[amsmath,thmmarks]{ntheorem}

% --- 表格 ---
\RequirePackage{array}                            % 表格列格式和 \extrarowheight
\RequirePackage{booktabs}                         % 三线表 \toprule \midrule \bottomrule
\RequirePackage{multirow}                         % 跨行单元格
\RequirePackage{threeparttable}                   % 表注 \tnote 与 tablenotes 环境

% --- 浮动体与标题 ---
\RequirePackage{caption}                          % 图表标题格式
\RequirePackage{subcaption}                       % 子图支持 subfigure 环境
\RequirePackage{bicaption}                        % 中英文双语题注 \bicaption
\RequirePackage[below]{placeins}                  % \FloatBarrier：浮动体不越过此处
\RequirePackage{float}                            % 提供 [H] 选项强制图表就地放置（不浮动）

% --- 页面样式 ---
\RequirePackage{fancyhdr}                         % 自定义页眉页脚
\RequirePackage{titletoc}                         % 自定义目录格式

% --- 工具宏包 ---
\RequirePackage{siunitx}                          % 国际单位制排版
\sisetup{inter-unit-product=\ensuremath{{}\cdot{}}}
\RequirePackage{pifont}                           % \ding 符号
\RequirePackage{ifthen}                           % 条件判断
\RequirePackage{etoolbox}                         % 环境钩子（表格全局格式）
\RequirePackage{pdfpages}                         % 插入 PDF 页面 \includepdf
% perpage：每页脚注重新编号；bottom：脚注固定在版心底部。编号样式见第十部分。
\RequirePackage[perpage,bottom]{footmisc}

% --- 学科扩展宏包（算法与代码的标题样式见第十五部分）---
\RequirePackage[version=4]{mhchem}                % 化学分子式 \ce{H2O}
\RequirePackage[ruled,linesnumbered,algochapter]{algorithm2e} % 算法伪代码，按章编号
\RequirePackage{listings}                         % 源代码排版
\RequirePackage{longtable}                        % 跨页长表格
\RequirePackage{enumitem}                         % 列表格式（见第十四部分）


%% ============================================================
%%   第四部分：字体配置
%% ============================================================
%%
%% 西文 Times New Roman、西文无衬线 Arial、中文（宋体、黑体、楷体、仿宋）三族
%% 分别确定字体来源：
%%
%%   1. 一族的全部字体文件都在 fonts/ 中时，整族使用这些文件；
%%   2. 否则整族使用系统中安装的同名字体（fontspec 对同一字体族只能统一按
%%      文件名或按字体名加载，因此一族之内不混用两种来源），并给出警告；
%%   3. 二者均不可用时报错，不回退到 STSong、Fandol 等字形不同的字体。
%%      报错后以 TeX 发行版自带的字体占位，只为避免连锁错误，编译仍以失败告终。
%%
%% 数学字体（第三部分）与等宽字体 TeX Gyre Cursor 由 TeX 发行版提供。
%% 字体文件清单与授权说明见 fonts/README.md。
%%

% ---- 字体来源检测辅助命令 ----
% \pku@iflocalfamily{<文件名列表>}{<齐全>}{<有缺失>}：列表中的文件是否都在 fonts/ 中；
% 缺失的文件名记入 \pku@missingfonts，供报错与警告使用。
\newcommand{\pku@iflocalfamily}[1]{%
  \def\pku@missingfonts{}%
  \@for\pku@fontfile:=#1\do{%
    \IfFileExists{fonts/\pku@fontfile}{}{%
      \edef\pku@missingfonts{%
        \ifx\pku@missingfonts\@empty\else\pku@missingfonts、\fi\pku@fontfile}%
    }%
  }%
  \ifx\pku@missingfonts\@empty
    \expandafter\@firstoftwo
  \else
    \expandafter\@secondoftwo
  \fi
}

% \pku@iffontloadable{<字体名列表>}{<均可用>}{<有不可用>}
% 用 XeTeX 原生 \font 检测系统字体能否真正加载（比 fontspec 的 \IfFontExistsTF
% 更可靠，后者会把 macOS 上无法加载的字体也报告为“存在”）。
% 字体缺失错误只在检测用的组内屏蔽。
\newif\ifpku@fontloadable
\newcommand{\pku@iffontloadable}[1]{%
  \global\pku@fontloadabletrue
  \@for\pku@fontname:=#1\do{%
    \begingroup
      \suppressfontnotfounderror=\@ne
      \font\pku@testfont="\pku@fontname" at 10pt\relax
      \ifx\pku@testfont\nullfont
        \global\pku@fontloadablefalse
      \fi
    \endgroup
  }%
  \ifpku@fontloadable
    \expandafter\@firstoftwo
  \else
    \expandafter\@secondoftwo
  \fi
}

% \pku@font@error{<系统字体名>}：报告一族字体缺失（每族一条）
\newcommand{\pku@font@error}[1]{%
  \ClassError{pkuthesis}{%
    缺少字体：fonts/ 中没有 \pku@missingfonts，\MessageBreak
    系统中也未安装 #1%
  }{%
    请把上述字体文件放入 fonts/（见 fonts/README.md），\MessageBreak
    或在系统中安装 #1 后重新编译。%
  }%
}

% \pku@font@fallbackwarning{<系统字体名>}：一族字体改用系统字体时给出警告（每族一条）
\newcommand{\pku@font@fallbackwarning}[1]{%
  \ClassWarningNoLine{pkuthesis}{%
    fonts/ 中缺少 \pku@missingfonts，\MessageBreak
    改用系统中安装的 #1。\MessageBreak
    系统字体的版本可能与 fonts/ 中的不同，字形可能与预期不一致；\MessageBreak
    建议把缺少的文件补齐到 fonts/（见 fonts/README.md）%
  }%
}

% ---- 西文字体配置 ----
% \pku@setlatinfamily{<设置命令>}{<系统字体名>}{<fonts/ 中的文件名前缀>}{<占位字体>}
% fonts/ 中的四个文件按 Windows 字体的命名：<前缀>.ttf、<前缀>bd.ttf、<前缀>i.ttf、
% <前缀>bi.ttf；占位字体为 TeX Gyre 系列。
\newcommand{\pku@setlatinfamily}[4]{%
  \pku@iflocalfamily{#3.ttf,#3bd.ttf,#3i.ttf,#3bi.ttf}{%
    #1{#3}[
      Path=fonts/,
      Extension=.ttf,
      BoldFont=#3bd,
      ItalicFont=#3i,
      BoldItalicFont=#3bi
    ]%
  }{%
    \pku@iffontloadable{#2}{\pku@font@fallbackwarning{#2}#1{#2}}{%
      \pku@font@error{#2}%
      #1{#4}[
        Extension=.otf,
        UprightFont=*-regular,
        BoldFont=*-bold,
        ItalicFont=*-italic,
        BoldItalicFont=*-bolditalic
      ]%
    }%
  }%
}
\pku@setlatinfamily{\setmainfont}{Times New Roman}{times}{texgyretermes}
\pku@setlatinfamily{\setsansfont}{Arial}{arial}{texgyreheros}

% 等宽字体（\texttt、代码）：Courier 风格的 TeX Gyre Cursor，不使用连字；放大 1.07 倍，
% 使小写字母高度与 Times New Roman 一致。
\setmonofont{texgyrecursor}[
  Scale=1.07,
  Ligatures=CommonOff,
  Extension=.otf,
  UprightFont=*-regular,
  BoldFont=*-bold,
  ItalicFont=*-italic,
  BoldItalicFont=*-bolditalic
]

% ---- 中文字体配置 ----
% 宋体、黑体、楷体、仿宋作为一族判定来源；\pku@cjkfontoptions 为对应的路径选项。
\pku@iflocalfamily{simsun.ttc,simhei.ttf,simkai.ttf,simfang.ttf}{%
  \newcommand{\pku@cjkfontoptions}{Path=fonts/,}%
  \newcommand{\pku@font@songti}{simsun.ttc}%
  \newcommand{\pku@font@heiti}{simhei.ttf}%
  \newcommand{\pku@font@kaiti}{simkai.ttf}%
  \newcommand{\pku@font@fangsong}{simfang.ttf}%
}{%
  \newcommand{\pku@cjkfontoptions}{}%
  \pku@iffontloadable{SimSun,SimHei,KaiTi,FangSong}{%
    \pku@font@fallbackwarning{SimSun、SimHei、KaiTi、FangSong}%
    \newcommand{\pku@font@songti}{SimSun}%
    \newcommand{\pku@font@heiti}{SimHei}%
    \newcommand{\pku@font@kaiti}{KaiTi}%
    \newcommand{\pku@font@fangsong}{FangSong}%
  }{%
    \pku@font@error{SimSun、SimHei、KaiTi、FangSong}%
    \newcommand{\pku@font@songti}{FandolSong-Regular.otf}%
    \newcommand{\pku@font@heiti}{FandolHei-Regular.otf}%
    \newcommand{\pku@font@kaiti}{FandolKai-Regular.otf}%
    \newcommand{\pku@font@fangsong}{FandolFang-Regular.otf}%
  }%
}
% Windows 中文字体（宋黑楷仿）没有真粗体，4.0 是经验值，与 Word 合成粗体观感一致
\newcommand{\pku@cjk@fakeboldstrength}{4.0}

% ItalicFont 设为楷体，\textit、\emph 中的中文排为楷体；
% 等宽中文（代码中的中文注释等）的直立与倾斜均用仿宋。
\setCJKmainfont[\pku@cjkfontoptions AutoFakeBold=\pku@cjk@fakeboldstrength, ItalicFont=\pku@font@kaiti]{\pku@font@songti}
\setCJKsansfont[\pku@cjkfontoptions AutoFakeBold=\pku@cjk@fakeboldstrength]{\pku@font@heiti}
\setCJKmonofont[
  \pku@cjkfontoptions
  AutoFakeBold=\pku@cjk@fakeboldstrength,
  ItalicFont=\pku@font@fangsong,
  BoldItalicFont=\pku@font@fangsong,
  BoldItalicFeatures={FakeBold=\pku@cjk@fakeboldstrength}
]{\pku@font@fangsong}

\xeCJKsetup{AutoFakeBold=\pku@cjk@fakeboldstrength}


%% ============================================================
%%   第五部分：中文字体族与字符类
%% ============================================================
%%
%% 中文字体族的快捷命令同时切换配对的西文字体：黑体配 Arial，宋体、楷体、仿宋
%% 配 Times New Roman。标题类文字因此是“黑体 + Arial”，正文是“宋体 + Times”。
%%

\setCJKfamilyfont{songti}[\pku@cjkfontoptions AutoFakeBold=\pku@cjk@fakeboldstrength, ItalicFont=\pku@font@kaiti]{\pku@font@songti} % 宋体，斜体用楷体
\newcommand{\songti}{\rmfamily\CJKfamily{songti}}

\setCJKfamilyfont{fangsong}[\pku@cjkfontoptions AutoFakeBold=\pku@cjk@fakeboldstrength]{\pku@font@fangsong}  % 仿宋
\newcommand{\fangsong}{\rmfamily\CJKfamily{fangsong}}

\setCJKfamilyfont{kaiti}[\pku@cjkfontoptions AutoFakeBold=\pku@cjk@fakeboldstrength]{\pku@font@kaiti}        % 楷体
\newcommand{\kaiti}{\rmfamily\CJKfamily{kaiti}}

\setCJKfamilyfont{heiti}[\pku@cjkfontoptions AutoFakeBold=\pku@cjk@fakeboldstrength]{\pku@font@heiti}        % 黑体
\newcommand{\heiti}{\sffamily\CJKfamily{heiti}}
\newcommand{\songtibf}[1]{{\songti\addCJKfontfeatures{FakeBold=\pku@cjk@fakeboldstrength}#1}}
\newcommand{\fangsongbf}[1]{{\fangsong\addCJKfontfeatures{FakeBold=\pku@cjk@fakeboldstrength}#1}}
\newcommand{\kaitibf}[1]{{\kaiti\addCJKfontfeatures{FakeBold=\pku@cjk@fakeboldstrength}#1}}
\newcommand{\heitibf}[1]{{\heiti\addCJKfontfeatures{FakeBold=\pku@cjk@fakeboldstrength}#1}}


% xeCJK 默认不把 U+2460–U+249B 归入 CJK 字符，这些字符会落到 Times New Roman。
% SimSun 等中文字体有 ①–⑩、⑴–⒇、⒈–⒛，而 Times New Roman 没有；归入 CJK 类后，
% 正文中直接输入的带圈数字与脚注编号都用中文字体的字形。
\xeCJKDeclareCharClass{CJK}{"2460 -> "249B}


%% ============================================================
%%   第六部分：字号与排版命令
%% ============================================================
%%
%% 每个 \type... 命令对应写作指南或 2024 Word 模板中的一种字体、字号与行距；
%% 数值已对照校准，请勿修改。字体配对见第五部分。
%%

% --- 封面字号 ---
% 题目栏、信息栏是表格，其行高即对应命令中的行距：题目栏 47.55bp、信息栏 32pt，
% 同 2024 Word 模板。
\newcommand{\typethesis}{\zihao{-0}\heiti}                                      % “博士/硕士研究生学位论文”：黑体小初
\newcommand{\typetitle}{\fontsize{26pt}{47.55bp}\heiti\bfseries\selectfont}     % 论文题目：黑体一号加粗
\newcommand{\typetitlelabel}{\fontsize{22pt}{47.55bp}\selectfont}               % “题目：”：宋体二号
\newcommand{\typecoverinfo}{\fontsize{16pt}{32pt}\fangsong\selectfont}          % 信息栏内容：仿宋三号
\newcommand{\typecoverlabel}{\fontsize{15pt}{32pt}\heiti\selectfont}            % 信息栏标签：黑体小三
\newcommand{\typecoverdegreeoption}{\zihao{3}\fangsong}                         % 学位类型勾选行：仿宋三号
\newcommand{\typecoverdate}{\zihao{3}}                                          % 日期：三号（字体见第十六部分 \pku@cdate）
% 学位类型勾选框（带勾 / 空）：正式封面与匿名评阅封面共用，尺寸随当前字号
\newcommand{\pku@covercheckedbox}{\begingroup\setlength{\fboxsep}{0pt}\setlength{\fboxrule}{0.75pt}\makebox[1em][c]{\ooalign{\hfil\raisebox{0.05ex}{\fbox{\rule{0pt}{0.66em}\rule{0.66em}{0pt}}}\hfil\cr\hfil\raisebox{0.17ex}{\hspace{0.25em}\scalebox{1.28}[1.20]{$\checkmark$}}\hfil\cr}}\endgroup}
\newcommand{\pku@coveremptybox}{\begingroup\setlength{\fboxsep}{0pt}\setlength{\fboxrule}{0.75pt}\makebox[1em][c]{\raisebox{0.05ex}{\fbox{\rule{0pt}{0.66em}\rule{0.66em}{0pt}}}}\endgroup}
% \pkuemptybox：与封面勾选框同一画法的空心方框，供用户使用
\newcommand{\pkuemptybox}{\pku@coveremptybox}

% --- 英文摘要页字号 ---
% 题目行距取 20pt：Word 中三号字单倍行距对齐文档网格后占两格（31.2bp），多行英文
% 题目间距过大
\newcommand{\typeabstracttitle}{\fontsize{16pt}{20pt}\sffamily\selectfont}      % 英文题目：Arial 三号
\newcommand{\typeabstractlabel}{\fontsize{12pt}{12pt}\sffamily\bfseries\selectfont} % “ABSTRACT”：Arial 加粗小四

% --- 正文字号 ---
% \normalsize 即正文规格：小四号，固定行距 20 磅，公式上下各空 6 磅。
% \normalsize 每次调用都会重设公式间距与一级列表参数，因此在此一并设置。
\DeclareRobustCommand{\normalsize}{%
  \@setfontsize\normalsize{12pt}{20pt}%
  \abovedisplayskip 6pt plus 2pt minus 2pt
  \abovedisplayshortskip\abovedisplayskip
  \belowdisplayskip\abovedisplayskip
  \belowdisplayshortskip\abovedisplayskip
  \let\@listi\@listI
}
\normalsize
\newcommand{\typetext}{\fontsize{12pt}{20pt}\songti\selectfont\setlength{\parindent}{2em}\setlength{\parskip}{0pt}} % 正文：宋体小四，固定行距 20 磅
\newcommand{\typechap}{\fontsize{16pt}{16pt}\heiti\selectfont}                  % 章标题：黑体三号，单倍行距
\newcommand{\typesec}{\fontsize{14pt}{20pt}\heiti\selectfont}                   % 节标题：黑体四号，固定行距 20 磅
\newcommand{\typesubsec}{\fontsize{13pt}{20pt}\heiti\selectfont}                % 二级节标题：黑体 13pt，固定行距 20 磅
\newcommand{\typesubsubsec}{\fontsize{12pt}{20pt}\heiti\selectfont}             % 三级节标题：黑体小四，固定行距 20 磅

% --- 页眉页脚字号 ---
\newcommand{\typeheader}{\fontsize{10.5pt}{13.65pt}\selectfont}                 % 页眉：五号，单倍行距
\newcommand{\typefooter}{\fontsize{9pt}{16pt}\selectfont}                       % 页码：小五号（同 2024 Word 模板；写作指南 1.11 为五号）

% --- 脚注字号 ---
% 小五号 9pt，行距 12pt（2024 Word 模板中脚注的单倍行距实测约 11.75pt）
\newcommand{\typefootnote}{\fontsize{9pt}{12pt}\selectfont}                     % 脚注：小五号，单倍行距
\newcommand{\typefootscript}{\fontsize{8pt}{8pt}\selectfont}                    % 脚注编号（上标）

% --- 其他字号 ---
\newcommand{\typetable}{\fontsize{11pt}{14.3pt}\songti\selectfont\setlength{\extrarowheight}{0pt}\renewcommand\arraystretch{1.42}} % 表格内容：宋体 11pt，单倍行距 14.3pt，行高含段前段后各 3 磅
\newcommand{\typebib}{\fontsize{10.5pt}{16pt}\selectfont\setlength{\bibsep}{3pt}} % 参考文献：五号，固定行距 16 磅，段前 3 磅


%% ============================================================
%%   第七部分：浮动体参数与公式间距
%% ============================================================
%%
%% 公式上下间距随 \normalsize 设置（见第六部分）。
%%

\renewcommand{\textfraction}{0.05}
\renewcommand{\topfraction}{0.95}
\renewcommand{\bottomfraction}{0.85}
\renewcommand{\floatpagefraction}{0.80}
\setcounter{topnumber}{3}
\setcounter{bottomnumber}{2}
\setcounter{totalnumber}{5}

% 浮动体与正文之间的间距：页顶浮动体下方的正文首行由 \topskip 定位，比文中浮动体
% 下方的正文行高出约 7pt，\textfloatsep 相应比 \intextsep 大 7pt，使两处间隙一致。
% 浮动页上的浮动体自页顶依次排列，彼此以 \floatsep 相隔。
\setlength{\intextsep}{10pt plus 2pt minus 2pt}
\setlength{\textfloatsep}{17pt plus 2pt minus 2pt}
\setlength{\floatsep}{8pt plus 2pt minus 2pt}
\setlength{\@fptop}{0pt}
\setlength{\@fpsep}{\floatsep}

\allowdisplaybreaks[4]   % 级别 4 = 总是允许长公式跨页断开


%% ============================================================
%%   第八部分：标题格式
%% ============================================================
%%
%% 各级标题的字号与段前段后间距按写作指南 1.7.1“标题”设置。
%% 章标题总在页顶，TeX 会先在页顶插入 \topskip，因此章标题的 beforeskip
%% 扣除 \topskip，二者合计为段前 24 磅。
%%

\ctexset{
  chapter = {
    format     = {\typechap\centering},
    nameformat = {\typechap},
    aftername  = {\hspace*{1em}},
    titleformat = {\typechap},
    beforeskip = {24pt-\topskip},
    afterskip  = {18pt}
  },
  section = {
    format     = {\typesec},
    nameformat = {\typesec},
    aftername  = {\hspace*{1em}},
    titleformat = {\typesec},
    beforeskip = {24pt},
    afterskip  = {6pt}
  },
  subsection = {
    format     = {\typesubsec},
    nameformat = {\typesubsec},
    aftername  = {\hspace*{1em}},
    titleformat = {\typesubsec},
    beforeskip = {12pt},
    afterskip  = {6pt}
  },
  subsubsection = {
    format     = {\typesubsubsec},
    nameformat = {\typesubsubsec},
    aftername  = {\hspace*{1em}},
    titleformat = {\typesubsubsec},
    beforeskip = {12pt},
    afterskip  = {6pt}
  }
}


%% ============================================================
%%   第九部分：定理环境
%% ============================================================
%%
%% 提供中文数学定理环境：定义、命题、引理、定理、推论、练习、证明、例等。
%% 证明不编号，其余按章编号，如“定义 2.1”。
%%

\theoremstyle{plain}
\theorembodyfont{\rmfamily}
\theoremheaderfont{\heiti}
\theoremseparator{\ }

\newtheorem{definition}{定义}[chapter]
\newtheorem{proposition}[definition]{命题}
\newtheorem{assumption}[definition]{假设}
\newtheorem{lemma}[definition]{引理}
\newtheorem{remark}[definition]{注}
\newtheorem{theorem}[definition]{定理}
\newtheorem{axiom}[definition]{公理}
\newtheorem{corollary}[definition]{推论}
\newtheorem{exercise}[definition]{练习}

% 证明与例的结尾标记：实心、空心方块，尺寸随当前字号
\newcommand{\pku@qedfilled}{%
  \begingroup
  \leavevmode\raisebox{0.1ex}{\rule{0.65em}{0.65em}}%
  \endgroup
}
\newcommand{\pku@qedopen}{%
  \begingroup
  \leavevmode
  \setlength{\fboxsep}{0pt}%
  \setlength{\fboxrule}{0.5pt}%
  \raisebox{0.1ex}{\fbox{\rule{0pt}{0.55em}\rule{0.55em}{0pt}}}%
  \endgroup
}

% 证明环境（不编号，结尾为实心方块）
\theoremstyle{nonumberplain}
\theoremseparator{：}
\theoremsymbol{\pku@qedfilled}
\newtheorem{proof}{证明}

% 例环境（按章编号，结尾为空心方块）
% ntheorem 的样式设置对其后定义的环境持续生效，这里恢复 plain 样式以便 example 编号。
\theoremstyle{plain}
\theoremseparator{\ }
\theoremsymbol{\pku@qedopen}
\newtheorem{example}{例}[chapter]

% 清除结尾标记，使用户在导言区用 \newtheorem 定义的环境与定义、定理等样式一致
\theoremsymbol{}


%% ============================================================
%%   第十部分：脚注格式
%% ============================================================
%%
%% 脚注格式（写作指南 1.7.3）：宋体小五号，单倍行距，悬挂缩进 1.5 字符。
%% 脚注编号使用 Unicode 带圈数字 ①②③…⑩，字形取自宋体（见第五部分）。
%%

% 脚注线长 2 英寸（144 磅）、粗 0.5pt，线中心距第一条脚注的基线 14pt，同 2024 Word 模板；
% 脚注线不占高度，正文与脚注之间的距离只由 \skip\footins 决定。
% \footnotesep 是每条脚注首行的支柱高度，取脚注行距 12pt 的 0.7 倍，使相邻两条脚注的
% 基线距与脚注内的行距同为 12pt（段前段后均为 0）。
\renewcommand{\footnoterule}{\kern-5.85\p@\hrule\@width2in\@height0.5\p@\kern5.35\p@}
\renewcommand{\footnotesize}{\typefootnote}
\setlength{\footnotesep}{8.4pt}

% 正文和脚注中的脚注编号均使用带圈数字；每页超过 10 个时回退为阿拉伯数字。
\newcommand{\pku@circledfootnumber}[1]{%
  \ifcase#1\or ①\or ②\or ③\or ④\or ⑤\or ⑥\or ⑦\or ⑧\or ⑨\or ⑩\fi
}
\newcommand{\pku@footnotemark}{%
  \ifnum\value{footnote}<11
    \pku@circledfootnumber{\value{footnote}}%
  \else
    \arabic{footnote}%
  \fi
}
\renewcommand{\thefootnote}{\pku@footnotemark}
\renewcommand{\@makefnmark}{%
  \hbox{\textsuperscript{\normalfont\typefootscript\@thefnmark}}%
}
\long\def\@makefntext#1{%
  \noindent
  \hangindent 1.5em
  \hb@xt@1.5em{\normalfont\@thefnmark\hss}%
  #1%
}


%% ============================================================
%%   第十一部分：目录格式
%% ============================================================

\setcounter{secnumdepth}{3}   % 编号深度到三级节（subsubsection）
\setcounter{tocdepth}{2}      % 目录深度到二级节（subsection）

% 目录格式（写作指南 1.5“目录”）：
%   章标题行：黑体小四号，固定行距 20 磅，段前 6 磅，段后 0 磅，居左
%   节、二级节：宋体小四号，固定行距 20 磅，段前段后 0 磅，分别缩进 1、2 个汉字符
% 编号栏宽度为“一位数编号 + 一个汉字”，同级各条标题竖向对齐：章“第一章”3em + 1em，
% 节“9.9”1.25em + 1em，二级节“9.9.9”2em + 1em；左边距 = 缩进 + 编号栏宽度。
% 编号更宽时该条的编号栏随之加宽，编号与标题之间至少空一个汉字，折行与标题文字对齐。
% 引导点与页码统一用 Times New Roman。引导点间距 4pt（小四号字宽的 1/3），排到页码之前，
% 末点与页码至少相隔 2pt；页码与版心右边缘对齐；标题折行时右侧留出 \@tocrmarg（2.55em）。
%
% 目录中章编号后不加 ctex 默认的 .3em，编号与标题的间距只由编号栏决定。
\ctexset{chapter/tocline = \CTEXnumberline{#1}#2}
% \pku@contentslabel{<编号栏宽度>}：在条目缩进处排编号；编号栏加宽的部分在条目
% 结束时计入 \leftskip（同 titletoc 的 \contentspush），使折行与标题文字对齐。
\newcommand{\pku@contentslabel}[1]{%
  \settowidth{\@tempdima}{\thecontentslabel\hspace{1em}}%
  \ifdim\@tempdima<#1\relax
    \setlength{\@tempdima}{#1}%
  \fi
  \xdef\pku@contentspush{\advance\leftskip\the\dimexpr\@tempdima-#1\relax}%
  \aftergroup\pku@contentspush
  \hspace*{-\@tempdima}\hb@xt@\@tempdima{\thecontentslabel\hfil}%
}
% \pku@contentsmargin 设当前条目的左右边距，\pku@contentspage 排引导点与页码。
\newcommand{\pku@contentsmargin}{\contentsmargin[\@tocrmarg]{\z@}}
\newcommand{\pku@contentspage}{\titlerule*[4pt]{.}\kern2pt\thecontentspage}
\titlecontents{chapter}[4em]%
  {\pku@contentsmargin\heiti\fontsize{12pt}{20pt}\selectfont\vspace{6pt}}%
  {\pku@contentslabel{4em}}{\hspace*{-4em}}%
  {\rmfamily\pku@contentspage}
\titlecontents{section}[3.25em]%
  {\pku@contentsmargin\fontsize{12pt}{20pt}\selectfont}%
  {\pku@contentslabel{2.25em}}{\hspace*{-2.25em}}%
  {\pku@contentspage}
\titlecontents{subsection}[5em]%
  {\pku@contentsmargin\fontsize{12pt}{20pt}\selectfont}%
  {\pku@contentslabel{3em}}{\hspace*{-3em}}%
  {\pku@contentspage}
% 插图目录、表格目录：条目缩进 1.5em、编号栏 2.3em（同 LaTeX 默认），引导点与页码同目录
\titlecontents{figure}[3.8em]%
  {\pku@contentsmargin\fontsize{12pt}{20pt}\selectfont}%
  {\contentslabel{2.3em}}{\hspace*{-2.3em}}%
  {\pku@contentspage}
\titlecontents{table}[3.8em]%
  {\pku@contentsmargin\fontsize{12pt}{20pt}\selectfont}%
  {\contentslabel{2.3em}}{\hspace*{-2.3em}}%
  {\pku@contentspage}

\ctexset{
  listfigurename = 插图目录,
  listtablename  = 表格目录
}

% 目录、插图目录、表格目录不入目录，但列入 PDF 书签：先换到新的奇数页，
% 使书签指向标题所在页
\newcommand{\pku@listbookmark}[2]{%
  \cleardoublepage
  \pdfbookmark[0]{#1}{#2}%
}
\let\pku@orig@tableofcontents\tableofcontents
\renewcommand{\tableofcontents}{%
  \pku@listbookmark{\contentsname}{pku@toc}%
  \pku@orig@tableofcontents
}
\let\pku@orig@listoffigures\listoffigures
\renewcommand{\listoffigures}{%
  \pku@listbookmark{\listfigurename}{pku@lof}%
  \pku@orig@listoffigures
}
\let\pku@orig@listoftables\listoftables
\renewcommand{\listoftables}{%
  \pku@listbookmark{\listtablename}{pku@lot}%
  \pku@orig@listoftables
}


%% ============================================================
%%   第十二部分：页眉页脚样式
%% ============================================================
%%
%% 页眉（写作指南 1.11：从摘要到最后每页均有）：
%%   偶数页（CE）：北京大学博士学位论文 / 北京大学硕士学位论文
%%   奇数页（CO）：当前章名
%% 页脚：页码居中
%%
%% 页眉线粗 0.75pt，与版心等宽。
%%

\pagestyle{fancy}
\fancyhf{}

% \cleardoublepage 为使下一页落在奇数页而插入的空白页不显示页眉页脚
\renewcommand{\cleardoublepage}{%
  \clearpage
  \if@twoside
    \ifodd\c@page\else
      \hbox{}%
      \thispagestyle{empty}%
      \newpage
      \if@twocolumn\hbox{}\newpage\fi
    \fi
  \fi
}

% 奇数页页眉的章名：正文各章为“第一章　引言”，附录为“附录 A　标题”；
% 前置与后置部分（\frontmatter、\backmatter 之后）的 \chapter 不编号，只显示章名
\renewcommand{\chaptermark}[1]{%
  \markboth{\if@mainmatter\CTEXthechapter\quad\fi #1}{}%
}

% --- 前置部分页面样式设置 ---
% 封面与版权页不印页码，PDF 页码标签为 a、b、c…；
% \makeabstract 起为大写罗马数字并启用页眉（见第十九部分）
\let\pku@orig@frontmatter\frontmatter
\renewcommand{\frontmatter}{%
  \pku@orig@frontmatter
  \pagenumbering{alph}%
  \fancyhf{}%
  \fancyfoot[CO,CE]{\typefooter\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

% --- 页眉（由 \makeabstract 与 \mainmatter 启用）---
\newcommand{\pku@enableheader}{%
  \fancyhead[CE]{\typeheader 北京大学\pku@degree@name 学位论文}%
  \fancyhead[CO]{\typeheader\leftmark}%
  \renewcommand{\headrulewidth}{0.75pt}%
}

% --- 正文部分页面样式设置 ---
\let\pku@orig@mainmatter\mainmatter
\renewcommand{\mainmatter}{%
  \pku@orig@mainmatter
  \pku@enableheader
  \fancyfoot[CO,CE]{\typefooter\thepage}%
}

% plain 页面样式（每章首页、摘要首页、目录首页自动使用）同样排页眉
\fancypagestyle{plain}{%
  \fancyhf{}%
  \pku@enableheader
  \fancyfoot[CO,CE]{\typefooter\thepage}%
}

% pkudeclaration 页面样式：保留页眉、不显示页码，用于原创性声明页
% （写作指南 1.11：封面和原创声明不要页码）。
\fancypagestyle{pkudeclaration}{%
  \fancyhf{}%
  \pku@enableheader
}


%% ============================================================
%%   第十三部分：段落与间距
%% ============================================================

\setlength{\parskip}{0pt}
\renewcommand{\baselinestretch}{1}

% 允许页面底部不对齐，避免为对齐而拉伸段落间距
\raggedbottom
\setlength{\multlinegap}{0mm}

% 孤行控制：段落首行不单独留在页底，末行不单独排到页顶，行间公式前的一行也不单独
% 排到页顶（正文段间无弹性，只有 10000 的罚分才能使页面提前断开）
\clubpenalty=10000
\@clubpenalty=\clubpenalty
\widowpenalty=10000
\displaywidowpenalty=10000

% 全局放宽断行容差，避免中英混排时大量 overfull hbox
\sloppy


%% ============================================================
%%   第十四部分：列表环境
%% ============================================================
%%
%% 列表与正文同为固定行距 20 磅，条目之间及列表前后不加额外间距（写作指南
%% 1.7.2：正文段落段前段后均为 0 磅）。单个列表可用 enumitem 选项覆盖，
%% 如 [label=(\alph*)]。
%%

\setlist{topsep=0pt, partopsep=0pt, itemsep=0pt, parsep=0pt}

% 默认 enumerate 标签格式：(1) (2) (3)...
\setlist[enumerate,1]{label=(\arabic*)}


%% ============================================================
%%   第十五部分：浮动体、图表标题与算法代码
%% ============================================================
%%
%% 图题在图片下方，表题在表格上方。
%% 图、表、算法、代码按章编号，如“图 3.1”“表 3.2”“算法 3.1”“代码 3.1”。
%%

% 三线表线宽：顶线、底线 1.5pt，栏目线 0.75pt
\setlength{\heavyrulewidth}{1.5pt}
\setlength{\lightrulewidth}{0.75pt}

% tabular、tabular*、longtable 默认使用 \typetable（宋体 11pt，单倍行距）；
% longtable 先结束上方的段落再切换字号，使该段仍按正文行距排版。
% 封面、原创性声明等非正文表格用 \pkudisablebodytableformat 关闭该格式；
% 该命令须放在 titlepage 或 \begingroup ... \endgroup 内，组结束时自动恢复。
\newif\ifpku@applytableformat
\pku@applytableformattrue
\AtBeginEnvironment{tabular}{\ifpku@applytableformat\typetable\fi}
\AtBeginEnvironment{tabular*}{\ifpku@applytableformat\typetable\fi}
\AtBeginEnvironment{longtable}{\par\ifpku@applytableformat\typetable\fi}
\newcommand{\pkudisablebodytableformat}{\pku@applytableformatfalse}

% longtable 不浮动，与上下正文的间距同文中浮动体
\setlength{\LTpre}{\intextsep}
\setlength{\LTpost}{\intextsep}

% 图表题默认格式：宋体 11pt，单倍行距。
\newcommand{\pku@captionfont}{\fontsize{11pt}{14pt}\songti\selectfont}
\DeclareCaptionFont{pkuCaption}{\pku@captionfont}

% 表格标题格式
% position=top 时 aboveskip 位于表题与表格之间（段后 6 磅），belowskip 位于
% 表题上方，与 \intextsep 一起相当于 Word 的段前 12 磅：上方正文与表题的基线距
% 约 27pt，与 2024 Word 模板实测相当
\captionsetup[table]{
  labelsep=quad,
  format=hang,
  justification=centerlast,
  font=pkuCaption,
  position=top,
  aboveskip=6pt,
  belowskip=6pt
}

% 图片标题格式
\captionsetup[figure]{
  labelsep=quad,
  format=hang,
  justification=centerlast,
  font=pkuCaption,
  position=bottom,
  aboveskip=6pt,
  belowskip=0pt
}

% 子图标题格式
\captionsetup[subfigure]{
  labelsep=quad,
  format=hang,
  justification=centerlast,
  font=pkuCaption,
  position=bottom,
  belowskip=0pt,
  aboveskip=6pt
}

% 中英文双语题注 \bicaption{<中文>}{<英文>}：英文题注另起一行，字体字号同中文
% 题注；英文标签写作“Fig 2.1”“Table 4.1”（写作指南 1.7.4 的示例），标签与题名之间
% 一个空格。题注行首尾带支柱，两条题注之间不加行间距，基线距即为题注行距。
% 插图目录、表格目录只收中文题注。
\DeclareBiCaptionSeparator{pku-tight}{\nointerlineskip}
\captionsetup{bi-separator=pku-tight}
\captionsetup[bi-second]{list=no}
\captionsetup[figure][bi-second]{name=Fig, labelformat=simple, labelsep=space}
\captionsetup[table][bi-second]{name=Table, labelformat=simple, labelsep=space}

% 表注（threeparttable 的 tablenotes）与表下资料来源：宋体五号，单倍行距
\newcommand{\pku@tablenotefont}{\fontsize{10.5pt}{13.65pt}\songti\selectfont}
\AtBeginEnvironment{tablenotes}{\pku@tablenotefont}

% \pkutablesource{<资料来源>}：放在表格之后，左对齐，段前 6 磅；在正文中段后 12 磅，
% 在浮动体、minipage 等盒子内不加段后间距，浮动体与正文之间由 \intextsep、\textfloatsep
% 隔开。在 threeparttable 内使用时与表格同宽。段前间距自上方表格（或表注）的底边量起，
% 跟在 longtable 之后时代替表后的 \LTpost。
\newcommand{\pkutablesource}[1]{%
  \par
  \ifinner\else
    \ifdim\lastskip=\LTpost \vskip-\lastskip \fi
  \fi
  \vspace{6pt}%
  {\pku@tablenotefont\raggedright
   \nointerlineskip
   \noindent\strut #1\strut\par}%
  \ifinner\else\vspace{12pt}\fi
}

% 算法：名称“算法”，关键字“输入”“输出”“数据”“结果”。标题排在顶线与标题线之间，
% 字体字号随算法正文（宋体小四）；标签“算法 2.1”与关键字一样加粗，题名不加粗
\SetAlgorithmName{算法}{算法}{算法目录}
\SetKwInput{KwIn}{输入}
\SetKwInput{KwOut}{输出}
\SetKwInput{KwData}{数据}
\SetKwInput{KwResult}{结果}
% algorithm2e 由 \algocf@captiontext 拼接标题（默认在标签后加冒号与空格）；本类在标签与
% 题名之间空一个汉字，标题首尾加支柱，使标题行与正文行同高、在两条线之间上下匀称
\renewcommand{\algocf@captiontext}[2]{%
  \algocf@captionlayout{\AlCapSty{\AlCapFnt\strut #1}%
    \AlCapNameSty{\AlCapNameFnt\quad #2\strut\endgraf}}%
}

% 代码：名称“代码”，标题样式同图表题；等宽字体，按字符自然宽度排列
\renewcommand{\lstlistingname}{代码}
\captionsetup[lstlisting]{labelsep=quad, font=pkuCaption}
\lstset{basicstyle=\ttfamily\small, columns=fullflexible, keepspaces=true}


%% ============================================================
%%   第十六部分：封面信息命令
%% ============================================================
%%
%% 用户在 frontmatter/cover.tex 中调用这些命令设置封面信息。
%% 除学位类型外，所有字段默认为空。空字段在封面上仍显示标签与下划线；
%% 只有副导师、联合导师两项为空时整行不显示。
%%
%% 用法示例：
%%   \ctitlefirstline{论文标题第一行}
%%   \ctitlesecondline{标题第二行（可选）}
%%   \cauthor{张三}
%%   \cdegreetype{academic}        % 或 professional
%%   \cdate{二〇二七}{五}
%%

% --- 中文封面信息 ---
\newcommand{\pku@ctitlefirstline}{}
\newcommand{\ctitlefirstline}[1]{\renewcommand{\pku@ctitlefirstline}{#1}}

\newcommand{\pku@ctitlesecondline}{}
\newcommand{\ctitlesecondline}[1]{\renewcommand{\pku@ctitlesecondline}{#1}}

\newcommand{\pku@caffiliation}{}
\newcommand{\caffiliation}[1]{\renewcommand{\pku@caffiliation}{#1}}

\newcommand{\pku@csubject}{}
\newcommand{\csubject}[1]{\renewcommand{\pku@csubject}{#1}}

\newcommand{\pku@cauthor}{}
\newcommand{\cauthor}[1]{\renewcommand{\pku@cauthor}{#1}}

\newcommand{\pku@cnumber}{}
\newcommand{\cnumber}[1]{\renewcommand{\pku@cnumber}{#1}}

\newcommand{\pku@cresearchfield}{}
\newcommand{\cresearchfield}[1]{\renewcommand{\pku@cresearchfield}{#1}}

\newcommand{\pku@csupervisor}{}
\newcommand{\csupervisor}[1]{\renewcommand{\pku@csupervisor}{#1}}

% 副导师和联合导师（可选，不调用则不显示）
\newcommand{\pku@cassosupervisor}{}
\newcommand{\cassosupervisor}[1]{\renewcommand{\pku@cassosupervisor}{#1}}

\newcommand{\pku@ccosupervisor}{}
\newcommand{\ccosupervisor}[1]{\renewcommand{\pku@ccosupervisor}{#1}}

% 学位类型：academic（学术学位，默认）或 professional（专业学位）
\newcommand{\pku@cdegreetype}{academic}
\newcommand{\cdegreetype}[1]{%
  \ifthenelse{\equal{#1}{academic}\OR\equal{#1}{professional}}{%
    \renewcommand{\pku@cdegreetype}{#1}%
  }{%
    \ClassError{pkuthesis}{%
      \string\cdegreetype\space 的参数应为 academic 或 professional%
    }{academic 表示学术学位，professional 表示专业学位。}%
  }%
}

% 日期：\cdate{<年>}{<月>}，用汉字书写，如 \cdate{二〇二七}{五}；
% 封面上数字部分用宋体，“年”“月”用黑体
\newcommand{\pku@cdate@year}{}
\newcommand{\pku@cdate@month}{}
\newcommand{\cdate}[2]{%
  \renewcommand{\pku@cdate@year}{#1}%
  \renewcommand{\pku@cdate@month}{#2}%
}
\newcommand{\pku@cdate}{%
  {\songti\pku@cdate@year}\hspace{0.2em}{\heiti 年}\hspace{0.5em}%
  {\songti\pku@cdate@month}\hspace{0.2em}{\heiti 月}%
}

% --- 匿名评阅封面信息（只在 anonymous 选项下显示，默认留白供手填）---
\newcommand{\pku@cfirstdiscipline}{}
\newcommand{\cfirstdiscipline}[1]{\renewcommand{\pku@cfirstdiscipline}{#1}}

\newcommand{\pku@cseconddiscipline}{}
\newcommand{\cseconddiscipline}[1]{\renewcommand{\pku@cseconddiscipline}{#1}}

\newcommand{\pku@cthesisnumber}{}
\newcommand{\cthesisnumber}[1]{\renewcommand{\pku@cthesisnumber}{#1}}

% --- 英文摘要页信息（\etitle 同时用作匿名评阅封面的英文题目）---
\newcommand{\pku@etitle}{}
\newcommand{\etitle}[1]{\renewcommand{\pku@etitle}{#1}}

\newcommand{\pku@esubject}{}
\newcommand{\esubject}[1]{\renewcommand{\pku@esubject}{#1}}

\newcommand{\pku@eauthor}{}
\newcommand{\eauthor}[1]{\renewcommand{\pku@eauthor}{#1}}

\newcommand{\pku@esupervisor}{}
\newcommand{\esupervisor}[1]{\renewcommand{\pku@esupervisor}{#1}}

\newcommand{\pku@eassosupervisor}{}
\newcommand{\eassosupervisor}[1]{\renewcommand{\pku@eassosupervisor}{#1}}

\newcommand{\pku@ecosupervisor}{}
\newcommand{\ecosupervisor}[1]{\renewcommand{\pku@ecosupervisor}{#1}}


%% ============================================================
%%   第十七部分：摘要信息命令
%% ============================================================
%%
%% 用法：在 frontmatter/abstract-zh.tex 中调用
%%         \chineseabstract{中文摘要内容}
%%         \chinesekeywords{关键词1，关键词2，...}
%%       在 frontmatter/abstract-en.tex 中调用
%%         \englishabstract{英文摘要内容}
%%         \englishkeywords{Keyword 1, Keyword 2, ...}
%%       然后在 main.tex 中调用 \makeabstract 排版摘要页
%%

\newcommand{\pku@chineseabstract}{}
\long\def\chineseabstract#1{\long\def\pku@chineseabstract{#1}}

\newcommand{\pku@chinesekeywords}{}
\newcommand{\chinesekeywords}[1]{\renewcommand{\pku@chinesekeywords}{#1}}

\newcommand{\pku@englishabstract}{}
\long\def\englishabstract#1{\long\def\pku@englishabstract{#1}}

\newcommand{\pku@englishkeywords}{}
\newcommand{\englishkeywords}[1]{\renewcommand{\pku@englishkeywords}{#1}}


%% ============================================================
%%   第十八部分：封面排版命令
%% ============================================================
%%
%% \makecover — 排版封面页；anonymous 选项下排匿名评阅封面。
%% 同时设置 PDF 元数据（xdvipdfmx 在输出第一页时写入，因此须在封面处设置）。
%%

% \pku@ifempty{<宏>}{<为空>}{<非空>}：可在表格行首展开的判空命令
\newcommand{\pku@ifempty}[1]{%
  \expandafter\ifx\expandafter\relax\detokenize\expandafter{#1}\relax
    \expandafter\@firstoftwo
  \else
    \expandafter\@secondoftwo
  \fi
}

% 学位类型勾选行：正式封面与匿名评阅封面共用。方框与文字之间空 0.5em，两组之间
% 空 2em，即 2024 Word 模板与匿名评阅封面文件中的 1 个、4 个半角空格（三号字约 8bp、32bp）。
\newcommand{\pku@degreebox}[1]{%
  \ifthenelse{\equal{\pku@cdegreetype}{#1}}{\pku@covercheckedbox}{\pku@coveremptybox}%
}
\newcommand{\pku@degreetypeline}{%
  \pku@degreebox{academic}\hspace{0.5em}学术学位\hspace{2em}\pku@degreebox{professional}\hspace{0.5em}专业学位%
}

% 封面信息栏标签：右对齐（冒号对齐），超出标签列的部分伸向左侧
\newcommand{\pku@coverlabel}[1]{\makebox[2.81cm][r]{#1：}}

\newcommand{\makecover}{%
  \hypersetup{
    pdftitle   = {\pku@ctitlefirstline\pku@ctitlesecondline},
    pdfsubject = {北京大学\pku@degree@name 学位论文}
  }%
  \ifpku@anonymous\else
    \hypersetup{pdfauthor = {\pku@cauthor}}%
  \fi
  \begin{titlepage}
  \thispagestyle{empty}
  \pkudisablebodytableformat
  \ifpku@anonymous
    \pku@makeanonymouscover
  \else
    \pku@makeformalcover
  \fi
  \cleardoublepage
  \end{titlepage}
}

% 封面宽度检查：题目栏或信息栏某项的自然宽度超过列宽时，该格折行，封面可能排不下
% 一页；此时给出警告，不缩放字号。题目栏（一号黑体，列宽 10.16cm）每行最多 11 个字，
% 信息栏（三号仿宋，列宽 7.62cm）每项最多 13 个汉字。
% \pku@checkcoverwidth{<字体>}{<内容>}{<列宽>}{<警告>}：内容的自然宽度超过列宽时给出警告
\newcommand{\pku@checkcoverwidth}[4]{%
  \settowidth{\@tempdima}{#1#2}%
  \ifdim\@tempdima>#3\relax
    \ClassWarning{pkuthesis}{#4}%
  \fi
}
% \pku@checktitlewidth{<本行命令>}{<内容>}{<另一行命令>}
\newcommand{\pku@checktitlewidth}[3]{%
  \pku@checkcoverwidth{\typetitle}{#2}{10.16cm}{%
    封面题目 \string#1 超出题目栏宽度，会折行，\MessageBreak
    封面可能因此排不下一页。题目每行不超过 11 个字，\MessageBreak
    请把部分文字移到 \string#3，或缩短题目%
  }%
}
% \pku@checkinfowidth{<栏目名>}{<命令>}{<内容>}
\newcommand{\pku@checkinfowidth}[3]{%
  \pku@checkcoverwidth{\typecoverinfo}{#3}{7.62cm}{%
    封面信息栏“#1”（\string#2）超出栏宽，会折行，\MessageBreak
    封面可能因此排不下一页。信息栏每项不超过 13 个汉字，\MessageBreak
    请缩短内容%
  }%
}

% 正式封面。信息栏与题目栏的列宽取自 2024 Word 模板的封面表格：
%   题目栏：自版心左边缘缩进 1.25cm；“题目：”列宽 2.37cm，题目列宽 10.16cm
%   信息栏：自版心左边缘缩进 1.75cm；标签列宽 2.81cm，内容列宽 7.62cm
%   两列之间空 0.19cm；内容居中写在 0.75pt 下划线上
% 各块之间的竖直间距可压缩，启用副导师、联合导师时封面仍为一页。
\newcommand{\pku@makeformalcover}{%
  \pku@checktitlewidth{\ctitlefirstline}{\pku@ctitlefirstline}{\ctitlesecondline}%
  \pku@checktitlewidth{\ctitlesecondline}{\pku@ctitlesecondline}{\ctitlefirstline}%
  \pku@checkinfowidth{姓名}{\cauthor}{\pku@cauthor}%
  \pku@checkinfowidth{学号}{\cnumber}{\pku@cnumber}%
  \pku@checkinfowidth{院系}{\caffiliation}{\pku@caffiliation}%
  \pku@checkinfowidth{专业}{\csubject}{\pku@csubject}%
  \pku@checkinfowidth{研究方向}{\cresearchfield}{\pku@cresearchfield}%
  \pku@checkinfowidth{导师姓名}{\csupervisor}{\pku@csupervisor}%
  \pku@checkinfowidth{副指导教师}{\cassosupervisor}{\pku@cassosupervisor}%
  \pku@checkinfowidth{联合导师}{\ccosupervisor}{\pku@ccosupervisor}%
  \setlength{\arrayrulewidth}{0.75pt}%
  \vspace*{8pt}%
  {\centering
    \includegraphics[width=8.31cm]{figures/logo.pdf}\par
    {\typethesis \pku@degree@name 研究生学位论文\par}}%
  \vspace{23pt}%
  \noindent\hspace*{1.25cm}{\typetitlelabel
    \begin{tabular}[t]{@{}c@{\hspace{0.19cm}}>{\centering\arraybackslash}p{10.16cm}@{}}
      \makebox[2.37cm]{\raisebox{-2.4mm}{题目：}} & \typetitle \pku@ctitlefirstline \\ \cline{2-2}
                                                 & \typetitle \pku@ctitlesecondline \\ \cline{2-2}
    \end{tabular}}\par
  \vspace{116.5pt minus 40pt}%
  \noindent\hspace*{1.75cm}{\typecoverlabel
    \begin{tabular}[t]{@{}r@{\hspace{0.19cm}}>{\centering\arraybackslash}p{7.62cm}@{}}
      \pku@coverlabel{姓\hphantom{姓名}名} & \typecoverinfo \pku@cauthor \\ \cline{2-2}
      \pku@coverlabel{学\hphantom{姓名}号} & \typecoverinfo \pku@cnumber \\ \cline{2-2}
      \pku@coverlabel{院\hphantom{姓名}系} & \typecoverinfo \pku@caffiliation \\ \cline{2-2}
      \pku@coverlabel{专\hphantom{姓名}业} & \typecoverinfo \pku@csubject \\ \cline{2-2}
      \pku@coverlabel{研究方向}            & \typecoverinfo \pku@cresearchfield \\ \cline{2-2}
      \pku@coverlabel{导师姓名}            & \typecoverinfo \pku@csupervisor \\ \cline{2-2}
      \pku@ifempty{\pku@cassosupervisor}{}{%
      \pku@coverlabel{副指导教师}          & \typecoverinfo \pku@cassosupervisor \\ \cline{2-2}}%
      \pku@ifempty{\pku@ccosupervisor}{}{%
      \pku@coverlabel{联合导师}            & \typecoverinfo \pku@ccosupervisor \\ \cline{2-2}}%
    \end{tabular}}\par
  \vspace{48pt minus 24pt}%
  {\centering\typecoverdegreeoption \pku@degreetypeline\par}%
  \vspace{32pt minus 12pt}%
  {\centering\typecoverdate \pku@cdate\par}%
}

% 匿名评阅封面：版式按研究生院《博士学位论文匿名评阅论文封面(2024)》（见 docs/），各行
% 基线位置按该 Word 文件实测，底部说明文字照录研究生院原件。研究生院只发布了博士版，
% master 选项下把标题与说明文字中的“博士”换成“硕士”。
% \lineskiplimit 取 -\maxdimen，使相邻两行的基线距严格等于 \baselineskip；额外的段距用
% \vspace 给出并可压缩，题目较长时封面仍为一页。左对齐的字段与说明文字距纸边 3.0cm
% （版心左缘再缩进 0.4cm），同 Word 文件的左页边距。说明文字固定在页面底部，不用
% \footnote，副标题与说明文字前的“*”只是上标符号。
\newcommand{\pku@makeanonymouscover}{%
  \parindent\z@ \parskip\z@ \lineskiplimit-\maxdimen
  \hbox{}% 零高度的行，基线位于版心顶端下方 \topskip 处
  % --- 标题：黑体小初加粗，基线距纸边 130.8bp ---
  {\centering
   \fontsize{36bp}{\dimexpr 130.8bp-1in-\voffset-\topmargin-\headheight-\headsep-\topskip\relax}\selectfont
   \heitibf{北京大学\pku@degree@name 学位论文}\par}%
  % --- 副标题：仿宋小二 ---
  {\centering\fangsong\fontsize{18bp}{40.5bp}\selectfont
   （匿名评阅论文封面\raisebox{6.5bp}{\fontsize{11.5bp}{0pt}\selectfont *}）\par}%
  % --- 字段：仿宋三号，行距 31.2bp（Word 文档网格两行），折行与内容左端对齐 ---
  {\fangsong\fontsize{16bp}{31.2bp}\selectfont
   \vspace{30.3bp minus 15bp}%
   \pku@anonymousfield{中文题目}{\pku@ctitlefirstline\pku@ctitlesecondline}%
   \pku@anonymousfield{英文题目}{\pku@etitle}%
   \vspace{31.2bp minus 15.6bp}%
   \pku@anonymousfield{一级学科}{\pku@cfirstdiscipline}%
   \pku@anonymousfield{二级学科}{\pku@cseconddiscipline}%
   \pku@anonymousfield{论文编号}{\pku@cthesisnumber}%
   % --- 学位类型、日期：仿宋三号，日期整行仿宋 ---
   \vspace{31.2bp minus 15.6bp}%
   {\centering\pku@degreetypeline\par}%
   \vspace{93.6bp minus 62.4bp}%
   {\centering\pku@cdate@year\hspace{0.2em}年\hspace{0.5em}\pku@cdate@month\hspace{0.2em}月\par}}%
  % --- 说明文字：宋体小五，固定行距 15bp；说明线底边距首行基线
  %     16.5bp，末行基线距版心底边 17.55bp（即距纸边 753.47bp）。折行同原件：xeCJK
  %     去掉行首开括号与行末冒号的空白，第 2 段第 3 行能多排“意：”，因此在“注”后
  %     用 \linebreak 断行 ---
  \vfill
  {\leftskip0.4cm \rightskip6bp \songti\fontsize{9bp}{15bp}\selectfont
   \rule{2in}{0.5bp}\par
   \vspace{1.5bp}%
   \makebox[1em][l]{\raisebox{3.5bp}{\fontsize{7bp}{0pt}\selectfont *}}%
   匿名评审的\pku@degree@name 学位论文使用统一格式的封页；字体、字号与排版格式、
   幅面大小应与正式论文相同，评阅后的学位论文可重新装订，制作成正式格式论文。\par
   \hspace*{1em}匿名评审的\pku@degree@name 学位论文内容应包含以下内容：①与封页统一格式的扉页；
   ②中文摘要（大约300～500字，3-5个关键词，一页为宜）；
   ③英文摘要（内容与中文摘要相同，3-5个关键词，一页为宜）；
   ④目录；⑤正文（包括文献综述、引言、注释和结论）；
   ⑥参考文献；⑦与论文相关而不带有个人色彩的学术内容的附件。注\linebreak
   意：论文中不可包含致谢、攻读\pku@degree@name 期间发表论文目录、随感、杂论等任何
   透露本文作者和导师姓名的信息。\par}%
  \vspace{\dimexpr 17.55bp-\prevdepth\relax}%
}
\newcommand{\pku@anonymousfield}[2]{%
  \hangindent=\dimexpr0.4cm+5em\relax
  \hangafter=1
  \hspace*{0.4cm}#1：#2\par
}


%% ============================================================
%%   第十九部分：摘要排版命令
%% ============================================================
%%
%% \makeabstract — 排版中英文摘要页，并自动启用页眉；页码从此处起为大写罗马数字。
%% 调用前须先通过 \chineseabstract{...}、\chinesekeywords{...}、
%%                \englishabstract{...}、\englishkeywords{...} 设置内容。
%%

\newcommand{\makeabstract}{%
  \pku@enableheader
  %
  % --- 中文摘要 ---
  \begin{titlepage}
  \pagenumbering{Roman}%
  \thispagestyle{plain}
  \phantomsection
  \pdfbookmark[0]{摘要}{bookmark:abstract-cn}
  \chapter*{摘要}
  \markboth{摘要}{摘要}
  {\typetext \pku@chineseabstract\par}
  % 关键词置于摘要页底部
  \vfill
  \noindent 关键词：\pku@chinesekeywords
  %
  % --- 英文摘要 ---
  \cleardoublepage
  \thispagestyle{fancy}
  \phantomsection
  \pdfbookmark[0]{ABSTRACT}{bookmark:abstract-en}
  \markboth{ABSTRACT}{ABSTRACT}
  % 英文摘要页自上而下为：英文标题（Arial 三号）、作者与导师（Times New Roman
  % 小四）、“ABSTRACT”（Arial 粗体小四）、摘要正文（Times New Roman 小四）。
  % 英文标题与“摘要”等章标题同一基线：段前 24 磅扣除 \topskip，英文标题的
  % 行距比章标题多 4pt，段前相应减少 4pt。anonymous 选项下不排作者与导师。
  % 居中用 \leftskip、\rightskip 实现，不用 center 环境，以免其 \topsep 改变
  % “ABSTRACT”上下的间距；\typetext 会把 \parindent 设为 2em，因此在居中
  % 块内须紧接着清零，否则居中行会右偏半个缩进。
  \vspace*{\dimexpr 20pt-\topskip\relax}%
  \begingroup
  \parindent\z@
  \leftskip\z@ plus 1fil
  \rightskip\z@ plus 1fil
  \parfillskip\z@
  {\typeabstracttitle\pku@etitle\par}
  \ifpku@anonymous\else
    \vspace{18pt}
    \typetext\parindent\z@
    \pku@eauthor
    \ifthenelse{\equal{\pku@esubject}{}}{}{~(\pku@esubject)}\par
    \ifpku@doctor Supervised\else Directed\fi{} by \pku@esupervisor\par
    \ifthenelse{\equal{\pku@eassosupervisor}{}}{}{%
      Associate Supervisor: \pku@eassosupervisor\par
    }%
    \ifthenelse{\equal{\pku@ecosupervisor}{}}{}{%
      Co-supervisor: \pku@ecosupervisor\par
    }%
  \fi
  \vspace{16pt}
  {\typeabstractlabel ABSTRACT\par}
  \endgroup
  \vspace{6pt}
  \typetext
  \pku@englishabstract
  % 英文关键词置于摘要页底部
  \vfill
  \noindent KEY WORDS: \pku@englishkeywords
  \cleardoublepage
  \end{titlepage}
}


%% ============================================================
%%   第二十部分：前置与后置部分环境
%% ============================================================

% \begin{pkudeclarationpage}[<行距>] ... \end{pkudeclarationpage}
%
% 版权声明、原创性声明和使用授权说明等“固定文字 + 自带排版”页面的排版环境：
% 字号小四，首行缩进 2em，段距 0pt，行距由可选参数给出（默认 20pt），并关闭
% 正文表格格式钩子。签名行、列表等需要顶格时在该行前加 \noindent。
\newenvironment{pkudeclarationpage}[1][20pt]{%
  \pkudisablebodytableformat
  \renewcommand{\baselinestretch}{1}%
  \setlength{\parskip}{0pt}%
  \setlength{\parindent}{2em}%
  \fontsize{12pt}{#1}\selectfont
}{%
  \par
}

% \begin{pkudenotation}[<符号列宽>] \item[<符号>] <说明> ... \end{pkudenotation}
%
% 主要符号对照表（写作指南 1.6：放在目录之后、正文之前，格式同章标题，内容同正文）：
% 标题另起奇数页，奇数页页眉为该名称，列入 PDF 书签，不入目录。
% 符号列默认宽 2.5cm、左对齐；说明文字为正文格式，折行与说明列对齐。
\newenvironment{pkudenotation}[1][2.5cm]{%
  \cleardoublepage
  \pdfbookmark[0]{主要符号对照表}{pku@denotation}%
  \chapter*{主要符号对照表}%
  \markboth{主要符号对照表}{}%
  \list{}{%
    \setlength{\labelwidth}{#1}%
    \setlength{\labelsep}{0pt}%
    \setlength{\leftmargin}{#1}%
    \setlength{\itemindent}{0pt}%
    \setlength{\topsep}{0pt}%
    \setlength{\partopsep}{0pt}%
    \setlength{\itemsep}{0pt}%
    \setlength{\parsep}{0pt}%
    \renewcommand{\makelabel}[1]{##1\hfil}%
  }%
}{%
  \endlist
}

% \begin{pkupublications} \item ... \end{pkupublications}
%
% 在学期间发表的论文、申请的专利等成果列表（写作指南 1.10：同参考文献列表格式）：
% 编号 [1]、[2]…，每个环境从 1 开始；字号、行距、条目间距与参考文献表相同。
% 编号左对齐，宽度与参考文献表的编号宽度（natbib 按最宽编号计算）相同，条目
% 文字与参考文献表的悬挂缩进对齐；参考文献表尚未排出或没有条目时取两位数编号的宽度。
% natbib 的计数器 NAT@ctr 在参考文献表结束时为条目数。
\newlength{\pku@biblabelwidth}
\AtEndEnvironment{thebibliography}{%
  \ifnum\c@NAT@ctr>\z@
    \global\pku@biblabelwidth\labelwidth
  \fi
}
% 参考文献表为空（尚无 \cite）时，ntheorem 的 \endtrivlist 不清除 \if@newlist，
% 其后第一个列表会报“missing \item”；在环境结束后复位。
\AfterEndEnvironment{thebibliography}{\global\@newlistfalse}
\newcounter{pku@publication}
\newenvironment{pkupublications}{%
  \typebib
  \list{\@biblabel{\arabic{pku@publication}}}{%
    \usecounter{pku@publication}%
    \ifdim\pku@biblabelwidth>\z@
      \setlength{\labelwidth}{\pku@biblabelwidth}%
    \else
      \settowidth{\labelwidth}{\@biblabel{99}}%
    \fi
    \renewcommand{\makelabel}[1]{##1\hfil}%
    \setlength{\leftmargin}{\labelwidth}%
    \addtolength{\leftmargin}{\labelsep}%
    \setlength{\topsep}{0pt}%
    \setlength{\partopsep}{0pt}%
    \setlength{\itemsep}{\bibsep}%
    \setlength{\parsep}{0pt}%
  }%
}{%
  \endlist
}

% \aitool[<参数设置>]{<名称、版本号与官方网址>}{<使用环节与具体用途>}{<验证过程>}
% \makeaistatement
%
% 学位论文使用人工智能工具声明（可选）。内容依据中国学位与研究生教育学会《规范研究生
% 学位论文与实践成果中人工智能工具使用指南》（2026）第七条，文字依据随其发布的声明参考
% 模板：标题与正文中的“学位论文（实践成果报告）”写作“学位论文”，第 1 项按第七条逐项
% 列出工具、使用环节与用途、参数设置和验证过程。每个 \aitool 登记一个工具，
% \makeaistatement 排出声明；没有登记工具时排“未使用人工智能工具声明”。
% 标题另起奇数页并入目录，各页保留页眉、不显示页码；字号、行距与签名行同原创性声明页。
% 小标题与其后内容、末段与签名行不跨页拆开。
\newcommand{\pku@aitool@list}{}
\newcounter{pku@aitool@count}
\newif\ifpku@aistatement@done
\newcommand{\aitool}[4][]{%
  \ifpku@aistatement@done
    \ClassWarning{pkuthesis}{%
      \string\aitool\space 写在 \string\makeaistatement\space 之后，\MessageBreak
      没有排入人工智能使用声明%
    }%
  \fi
  \stepcounter{pku@aitool@count}%
  \g@addto@macro\pku@aitool@list{\pku@aitool@item{#1}{#2}{#3}{#4}}%
}
\newcounter{pku@aitool}
\newcommand{\pku@aitool@item}[4]{%
  \item 工具：#2\par\nobreak
  使用环节与用途：#3\par
  \if\relax\detokenize{#1}\relax\else 参数设置：#1\par\fi
  验证过程：#4\par
}
\newcommand{\pku@aistatement@heading}[1]{%
  \par\vspace{6pt}%
  \noindent{\bfseries #1}\par\nobreak\@afterheading
}
\newcommand{\makeaistatement}{%
  \global\pku@aistatement@donetrue
  \ifnum\value{pku@aitool@count}=\z@
    \def\pku@aistatement@title{研究生学位论文未使用人工智能工具声明}%
  \else
    \def\pku@aistatement@title{研究生学位论文使用人工智能工具声明}%
  \fi
  \cleardoublepage
  \begingroup
  \pagestyle{pkudeclaration}%
  \phantomsection
  \addcontentsline{toc}{chapter}{\pku@aistatement@title}%
  \chapter*{\pku@aistatement@title}%
  \markboth{\pku@aistatement@title}{}%
  \thispagestyle{pkudeclaration}%
  \begin{pkudeclarationpage}[23.4pt]
  \ifnum\value{pku@aitool@count}=\z@
    本学位论文的研究与撰写过程未使用任何生成式人工智能工具（指能够根据提示自动生成文本、代码、图表等内容的大模型及其衍生工具）。\par
    所有内容均基于个人研究、文献阅读及实验数据完成，本人承诺符合学术诚信要求，论文中不存在任何人工智能辅助生成内容。违反本声明所产生的责任与后果，由本人独立承担。\par
  \else
    本学位论文的研究与撰写过程，使用了生成式人工智能辅助工具。现按照要求披露如下：\par
    \pku@aistatement@heading{1.\enskip 使用的生成式人工智能工具及用途}
    % 编号宽度：两个全角括号共 2em，加最大编号的数字宽度
    \begin{list}{（\arabic{pku@aitool}）}{%
      \usecounter{pku@aitool}%
      \settowidth{\labelwidth}{\arabic{pku@aitool@count}}%
      \addtolength{\labelwidth}{2em}%
      \setlength{\labelsep}{0pt}%
      \setlength{\leftmargin}{\labelwidth}%
      \addtolength{\leftmargin}{2em}%
      \setlength{\topsep}{0pt}%
      \setlength{\partopsep}{0pt}%
      \setlength{\itemsep}{0pt}%
      \setlength{\parsep}{0pt}%
      \renewcommand{\makelabel}[1]{##1\hfil}%
    }%
    \pku@aitool@list
    \end{list}
    \pku@aistatement@heading{2.\enskip 使用边界与责任说明}
    本学位论文的核心观点、研究设计、实验方案、论证过程均由本人独立完成；人工智能生成内容均经过本人人工审核、修改与验证，并对其内容负责。本人对论文全部内容的原创性、真实性、学术规范性承担全部责任，不存在由人工智能代写、伪造等学术不端行为。\par
    \pku@aistatement@heading{3.\enskip 承诺}
    本人承诺人工智能工具在学位论文中的使用符合国家相关法律法规及学校具体细则要求，不存在不当使用行为，愿意接受审查与监督，并独立承担相应责任和后果。\par
  \fi
  \nobreak\vspace{24pt}%
  \noindent\hspace*{12.5em}作者签名：\hspace{5em}日期：\hspace{2.5em}年\hspace{1.5em}月\hspace{1.5em}日
  \end{pkudeclarationpage}
  \clearpage
  \endgroup
}


%% ============================================================
%%   第二十一部分：工具命令
%% ============================================================

% \cite 使用顺序编码制的上标引用。
% \ucite 输出行内数字引用，用于序号作为句子成分（如“文献[3]指出”）或图表
% 标题等不宜用上标的场合；只在当前为上标样式时临时切换，不改变全局引用样式。
\newcommand{\pku@ucite@raise}{0.15ex}
\DeclareRobustCommand{\ucite}[1]{%
  \ifNAT@super
    \citestyle{numbers}%
    \raisebox{\pku@ucite@raise}{\cite{#1}}%
    \citestyle{super}%
  \else
    \cite{#1}%
  \fi
}

% 黄色高亮标记：在草稿中标出待改内容，正式论文中删除全部调用
% \yellowmark      — 行内短文本，不换行
% \yellowmarkpar   — 独占一行的段落块，支持自动换行
\newcommand{\yellowmark}[1]{\colorbox{yellow}{#1}}
\newcommand{\yellowmarkpar}[1]{%
  \par\noindent
  \colorbox{yellow}{\parbox{\dimexpr\linewidth-2\fboxsep}{#1}}%
  \par
}


%% ============================================================
%%   第二十二部分：参考文献与 hyperref
%% ============================================================
%%
%% gbt7714（内部加载 natbib）先于 hyperref 加载。hyperref 会重定义许多内部命令，
%% 按惯例最后加载。hidelinks 去掉链接的颜色与边框，链接仍可点击。
%%
%% 参考文献样式 pkuthesis-numerical.bst（gbt7714-numerical 的修改版）、标题与
%% 字号均由本类设置，main.tex 中只写 \bibliography{...}；在 main.tex 中写的
%% \bibliographystyle 给出警告后忽略。
%%

\RequirePackage[sort]{gbt7714}

% natbib 按样式名设置引用格式：顺序编码制，上标方括号
\@namedef{bibstyle@pkuthesis-numerical}{\bibpunct{[}{]}{,}{s}{,}{\textsuperscript{,}}}
% 样式由本类在 \begin{document} 处写入 .aux。.aux 中有两条 \bibstyle 时 BibTeX 报错，
% 因此用户写的 \bibliographystyle（常见于从其他模板复制的 main.tex）只给出警告。
\let\pku@bibliographystyle\bibliographystyle
\renewcommand{\bibliographystyle}[1]{%
  \ClassWarning{pkuthesis}{%
    参考文献样式由文档类设置为 pkuthesis-numerical，\MessageBreak
    已忽略 \string\bibliographystyle{#1}，请删去这一行%
  }%
}
\AtBeginDocument{\pku@bibliographystyle{pkuthesis-numerical}}

% 参考文献表：五号，固定行距 16 磅，条目段前 3 磅；孤行控制同正文
\renewcommand{\bibfont}{\typebib}
\AddToHook{cmd/bibitem/before}{\@clubpenalty=10000 \widowpenalty=10000 }

% “参考文献”标题另起奇数页并入目录：先换到新的奇数页，再放锚点、写目录项，
% 使目录条目与书签指向标题所在页的版心顶部（与各章及目录、符号表一致）
\renewcommand{\bibsection}{%
  \cleardoublepage
  \phantomsection
  \addcontentsline{toc}{chapter}{\bibname}%
  \chapter*{\bibname}%
  \markboth{\bibname}{\bibname}%
}

% PDF 书签列到二级节，与目录的默认深度相同，不随文中对 tocdepth 的改动变化
\RequirePackage[
  bookmarksnumbered=true,
  bookmarksopen=true,
  bookmarksopenlevel=1,
  bookmarksdepth=subsection,
  hidelinks,
  pdfencoding=auto
]{hyperref}

% 章节标题中的 \bm 在 PDF 书签里写作普通字符
\pdfstringdefDisableCommands{\let\bm\@firstofone}

% 网址使用正文字体
\urlstyle{same}


\endinput
