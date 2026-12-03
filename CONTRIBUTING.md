# 参与贡献

欢迎通过 [Issue](https://github.com/bcacdwk/pku_thesis/issues) 报告问题，通过 Pull Request 提交改进。报告编译问题或格式偏差时，请使用对应的 Issue 模板，附上环境信息、最小复现片段，或与写作指南、Word 格式模板的对照。粘贴日志与截图前，请先删去其中的本机路径、姓名、学号与未公开的论文内容。

## 本地开发

环境要求与 [README](README.md#环境要求) 相同。所有命令在仓库根目录运行：

```sh
latexmk main.tex           # 默认（博士）
latexmk -usepretex='\PassOptionsToClass{master}{pkuthesis}' -jobname=main-master main.tex
latexmk -usepretex='\PassOptionsToClass{anonymous}{pkuthesis}' -jobname=main-anonymous main.tex
python3 check.py --build   # 编译并检查交叉引用、文献、插图与日志
```

`-usepretex` 在不修改 `main.tex` 的情况下加入类选项，`-jobname` 使变体输出为 `main-master.pdf`、`main-anonymous.pdf`（已被 `.gitignore` 忽略）。

提交前确认：

- 默认编译的 `.build/main.log` 中没有 Warning、Overfull 与 Underfull，`.build/main.blg` 中没有警告；
- `master`、`anonymous` 两个变体编译成功；
- `python3 check.py --build` 的退出码为 0（源文件中的 `\yellowmark` 与红字属于提示项，不影响退出码）。

## 文档类结构

`pkuthesis.cls` 分为 22 个部分，每部分以 `%%   第X部分：标题`（中文数字）开头，可直接搜索，如“第十二部分”。

| 部分 | 内容 |
|---|---|
| 一 | 选项声明与处理 |
| 二 | 加载基础文档类 |
| 三 | 宏包加载 |
| 四 | 字体配置 |
| 五 | 中文字体族与字符类 |
| 六 | 字号与排版命令 |
| 七 | 浮动体参数与公式间距 |
| 八 | 标题格式 |
| 九 | 定理环境 |
| 十 | 脚注格式 |
| 十一 | 目录格式 |
| 十二 | 页眉页脚样式 |
| 十三 | 段落与间距 |
| 十四 | 列表环境 |
| 十五 | 浮动体、图表标题与算法代码 |
| 十六 | 封面信息命令 |
| 十七 | 摘要信息命令 |
| 十八 | 封面排版命令 |
| 十九 | 摘要排版命令 |
| 二十 | 前置与后置部分环境 |
| 二十一 | 工具命令 |
| 二十二 | 参考文献与 hyperref |

第六部分的 `\type…` 命令定义各处的字体、字号与行距，其他部分通过它们引用格式：

| 命令 | 用于 |
|---|---|
| `\typethesis`、`\typetitlelabel`、`\typetitle` | 封面的“博士/硕士研究生学位论文”“题目：”与论文题目 |
| `\typecoverlabel`、`\typecoverinfo` | 封面信息栏的标签与内容 |
| `\typecoverdegreeoption`、`\typecoverdate` | 封面的学位类型勾选行与日期 |
| `\typeabstracttitle`、`\typeabstractlabel` | 英文摘要页的题目与“ABSTRACT” |
| `\typetext` | 正文 |
| `\typechap`、`\typesec`、`\typesubsec`、`\typesubsubsec` | 章、节、二级节、三级节标题 |
| `\typeheader`、`\typefooter` | 页眉、页码 |
| `\typefootnote`、`\typefootscript` | 脚注文字、脚注编号 |
| `\typetable` | 表格内容 |
| `\typebib` | 参考文献表 |

## 格式改动的依据

每一处格式改动都需要给出依据，二者之一：

- 《北京大学研究生学位论文写作指南》（学位办公室，2014；下称写作指南）中的条目，写条目编号（如“1.11”），必要时加名称。写作指南全文见 `docs/北京大学研究生学位论文写作指南.pdf`；`chapters/chap03.tex` 是它第一、三章的转录，其中带“非写作指南内容”标签的内容不属于写作指南，不能作为依据；
- 与研究生院的博士、硕士 Word 格式模板(2024)（下称 2024 Word 模板）的对照测量：对应页面的截图，或文字基线、线条位置等坐标。博士、硕士各一份：`docs/博士研究生学位论文格式模板(2024).doc`、`docs/硕士研究生学位论文格式模板(2024).doc`。

写作指南有明文规定时以写作指南为准，未规定的细节跟随 Word 模板。例外有两类：写作指南与两份 Word 模板不一致的少数几处（如页码字号）跟随较新的 Word 模板，并在 `chap03.tex` 的“本模板”脚注中注明；黑体处的西文与数字配 Arial、宋体处配 Times New Roman（含标题编号），是本模板的统一做法。

## 代码与注释约定

- 中文注释与文档使用全角标点，中文引号用“”；命令、宏包、选项名保留英文原名。
- 注释只写代码当前的约束与意图，不写修改经过；面向使用者的变化写进 `CHANGELOG.md`。
- 注释中引用写作指南时同样写条目编号，不写 `chap03.tex` 的行号。
- 类内部的宏一律使用 `\pku@` 前缀。增删或修改公开命令时，同步更新 README 的命令速查。
- 不留 TODO、FIXME 与调试残留。
- 文本文件使用 UTF-8（无 BOM）与 LF 换行，行尾无空白，文件以换行结尾。
- `check.py` 保持现有风格（中文文档字符串与注释、dataclass、类型标注），兼容 Python 3.7。

`.latexmkrc`、`check.py`、`.vscode/`、`.github/` 与 `fonts/` 会在使用者的机器上执行或被直接信任，涉及这些文件的改动会逐行审查。

## 发布流程

版本号采用语义化版本（`主版本.次版本.修订号`）。以下四处必须一致：

1. `pkuthesis.cls` 中的 `\ProvidesClass{pkuthesis}[<YYYY/MM/DD> v<版本> Peking University thesis class]`；
2. `CHANGELOG.md` 中对应的 `## <版本> - <YYYY-MM-DD>` 一节；
3. `.github/ISSUE_TEMPLATE/` 中两个模板的版本 placeholder；
4. git tag `v<版本>`。

发布步骤：

1. 更新以上版本信息与 `CHANGELOG.md`；
2. 在仓库根目录运行 `latexmk main.tex`，重新生成 `main.pdf`；
3. 用 poppler 的 `pdftoppm` 重新生成预览图（`-f`、`-l` 为物理页码：封面为第 1 页，中文摘要为第 5 页，正文页取第二章中同时有图和表的一页）：

   ```sh
   pdftoppm -r 80 -png -singlefile -f 1 -l 1 main.pdf docs/preview-cover
   pdftoppm -r 80 -png -singlefile -f 5 -l 5 main.pdf docs/preview-abstract
   pdftoppm -r 80 -png -singlefile -f <页码> -l <页码> main.pdf docs/preview-body
   ```

4. 提交后推送 tag，GitHub Actions 编译通过后用 GitHub CLI（`gh`）创建 Release 并附上 `main.pdf`，Release 正文取 `CHANGELOG.md` 中与 tag 同版本的一节。

## 许可

提交的贡献默认按 LaTeX Project Public License 1.3c 或更新版本授权，与本作品相同（见 [README](README.md#许可证) 与 [LICENSE](LICENSE)）。
