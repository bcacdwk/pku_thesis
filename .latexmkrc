# SPDX-License-Identifier: LPPL-1.3c+
# Copyright (C) 2025-2026 邵瀚雍 (Hanyong Shao)
#
# latexmk 编译配置：XeLaTeX + BibTeX，中间文件放在 .build/。
# 在仓库根目录运行 latexmk main.tex；其他命令见 README.md 的“编译”一节。

# 5 = 用 xelatex 生成 PDF（本模板只支持 XeLaTeX）
$pdf_mode = 5;
$xelatex = 'xelatex -synctex=1 -interaction=nonstopmode -file-line-error -no-mktex=tfm %O %S';

# 1.5 = bib 文件存在时才运行 bibtex；清理时只在 bib 文件都存在（.bbl 可重新生成）时删除 .bbl
$bibtex_use = 1.5;

# 中间文件放入 .build/，PDF 和 synctex 留在项目根目录
$aux_dir = '.build';

# 预先创建 \include 所需的 aux 子目录，避免首轮编译报错；路径相对于运行 latexmk 的当前目录。
# 在其他子目录中新增 \include 的文件时，把该目录加入列表。
use File::Path qw(make_path);
make_path(map { "$aux_dir/$_" } qw(chapters backmatter));

# latexmk -c 时额外清理的扩展名：ntheorem、algorithm2e 与 listings 生成的列表文件
$clean_ext = 'thm loa lol';
