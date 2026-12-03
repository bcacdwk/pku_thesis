# 字体文件

本目录存放模板使用的 12 个随 Microsoft Windows 提供的字体文件，取自 Windows 11 的 `C:\Windows\Fonts\`。仓库附带这些文件，克隆后无需安装字体即可编译，并且在 macOS、Windows 与 Linux 上得到相同的字形。

| 文件 | 字体 | 版本 | SHA-256 |
|---|---|---|---|
| `simsun.ttc` | SimSun（宋体） | 5.18 | `346c3d9c8c827faa22c0d7951a9d6e2dcbb1ceb9501ee4533ddf8026ddc21735` |
| `simhei.ttf` | SimHei（黑体） | 5.03 | `aa4560dd8fe5645745fed3ffa301c3ca4d6c03cbd738145b613303961ba733b8` |
| `simkai.ttf` | KaiTi（楷体） | 5.01 | `9dd76f7ab430edd091db24c3f18e71410325c1414141aad5fe67947873ffba06` |
| `simfang.ttf` | FangSong（仿宋） | 5.01 | `3e2d44b01c9a248a61bedae4f15c8aae501328b1f7adfe6e111a5da5aa5c5104` |
| `times.ttf` | Times New Roman | 7.01 | `30785cb0787fd4e74bbde696341c650b0d83bada16a6736d7913af129e01d560` |
| `timesbd.ttf` | Times New Roman Bold | 7.01 | `399d33cf8ffee6406c4cff05f76034fd92bd56030685f364c1e1f0e3d9e8d13f` |
| `timesi.ttf` | Times New Roman Italic | 7.01 | `06e8fdc2e44a0e3ae429995a5c36c2087956e069b4884aeebff7d872d973ba87` |
| `timesbi.ttf` | Times New Roman Bold Italic | 7.01 | `df02eb0e8644b8ebecf1e6c7ba2807871dd291ffa7000cd09916338e92bf53a8` |
| `arial.ttf` | Arial | 7.00 | `c9b76220a5be42ead4733611e417cd65c5fd8aeaa33eb56576ac378a37d130a1` |
| `arialbd.ttf` | Arial Bold | 7.00 | `766f06ac8761f82f25d032a220e89438f6064591af9915061f20b949efdedf69` |
| `ariali.ttf` | Arial Italic | 7.00 | `79a5742b865cf06891d4ae43e42cac0e5169c7b7b06b5b3c24ef8e0966d27b62` |
| `arialbi.ttf` | Arial Bold Italic | 7.00 | `e432c1b3568bd207e30e3d52d41e6431ea53a679eb52dd79b1a36aa6a4f3b994` |

版本号取自字体文件内记录的版本（name 表中的 `Version x.xx`）。核对这些文件是否与上表一致，或与自己 Windows 系统中的文件比对：

```sh
shasum -a 256 fonts/*.tt?                     # macOS；Linux 也可用 sha256sum
Get-FileHash -Algorithm SHA256 fonts\*.tt?    # Windows PowerShell
```

## 加载规则

`pkuthesis.cls` 把这些文件分为三个字体族，逐族决定字体来源：

| 字体族 | 文件 | 系统字体名 | 用途 |
|---|---|---|---|
| 西文衬线 | `times.ttf` `timesbd.ttf` `timesi.ttf` `timesbi.ttf` | Times New Roman | 正文等宋体、楷体、仿宋文字中的西文与数字 |
| 西文无衬线 | `arial.ttf` `arialbd.ttf` `ariali.ttf` `arialbi.ttf` | Arial | 标题等黑体文字中的西文与数字；英文摘要页的题目与“ABSTRACT”；`\textsf` |
| 中文 | `simsun.ttc` `simhei.ttf` `simkai.ttf` `simfang.ttf` | SimSun、SimHei、KaiTi、FangSong | 宋体、黑体、楷体、仿宋 |

1. 一族的文件在本目录中齐全时，整族使用这些文件。
2. 缺少其中任何一个文件时，整族改用系统中已安装的同名字体（上表“系统字体名”一列），并给出警告，写明缺少的文件。系统字体的版本可能与上表不同，字形可能与预期不一致。
3. 系统中也没有时，编译报一条错误，写明这一族缺少哪些文件以及解决办法；编译以失败结束。

模板不会改用 STSong、Fandol 等字形不同的字体排出结果，以免同一份源码在不同机器上得到不同的字形。

## 由 TeX 发行版提供的字体

以下字体随 TeX Live、MacTeX 与 MiKTeX 发布，不在本目录中：

- 数学字体：TeX Gyre Termes Math（`texgyretermes-math.otf`，Times 风格）；`\mathcal`、`\mathscr` 及其粗体取自 XITS Math（`XITSMath-Regular.otf`、`XITSMath-Bold.otf`）。
- 等宽字体：TeX Gyre Cursor（`texgyrecursor-*.otf`，Courier 风格），用于 `\texttt` 与代码；等宽文字中的汉字使用仿宋。

## 授权说明

以上 12 个字体随 Microsoft Windows 提供，Times New Roman 与 Arial 的版权归 Monotype，宋体、黑体、楷体、仿宋的版权归北京中易电子，不在本仓库许可证范围内。这些字体的授权只允许在文档中嵌入与打印；本仓库附带它们未获权利人授权，仅供非营利、非商业的学术论文写作自用。权利人提出要求时，将立即从仓库中删除。

不需要或不能使用这些文件时，删除它们，模板会按上述第 2 步改用系统中已安装的同名字体。
