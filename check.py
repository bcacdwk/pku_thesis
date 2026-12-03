#!/usr/bin/env python3
# SPDX-License-Identifier: LPPL-1.3c+
# Copyright (C) 2025-2026 邵瀚雍 (Hanyong Shao)
"""论文源码自检：交叉引用、文献引用、插图文件与编译日志。

用法（可在任意目录下运行，路径以脚本所在目录为准；需要 Python 3.7 或更新）：
    python3 check.py            静态检查 + 读取上次编译的 .build/main.log
    python3 check.py --build    先运行 latexmk main.tex，再检查
    python3 check.py --no-log   只做静态检查

检查项（计入问题数）：
    1. \\input、\\include 的 tex 文件是否存在、是否为 UTF-8 编码
    2. \\ref 等引用的 label 是否存在，label 是否重复定义
    3. \\bibliography 列出的 bib 文件是否存在、是否为 UTF-8 编码，条目的键后是否误用
       全角逗号；\\cite 等引用的 key 是否在其中；bib 中是否有重复的 key（与 BibTeX
       一样不区分大小写）
    4. \\includegraphics、\\includepdf 引用的文件是否存在
    5. 编译日志中的错误、缺字、未定义引用、重复 label、缺失文件；bibtex 的警告与错误
       （相同的只计一次）
    1、4 中用 \\ 分隔目录的路径（如 chapters\\chap01）报告为缺失，并提示改用 /。

提示项（不计入问题数）：
    6. 源文件中的 \\yellowmark、\\yellowmarkpar 与红字（\\color{red}、\\textcolor{red}）
    7. 图片目录中未被插入的图片与非图片文件
    8. 编译日志中的 Overfull、字体替换（Font shape … undefined）与 pkuthesis 的警告（如封面
       字段超宽、改用系统字体）；全文尚无引用时 bibtex 的“I found no \\citation commands”

从 main.tex 出发，只检查经 \\input / \\include 引入的文件；注释掉的内容与 \\iffalse … \\fi
中的内容不计，\\ifpkuanonymous 的两个分支都计入。插图搜索路径取各文件中 \\graphicspath
所列目录的并集，都没有时为 figures/。

退出码：0 未发现问题；1 发现问题或编译失败；2 脚本自身出错或用法错误。
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
import time
import traceback
from bisect import bisect_right
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path
from typing import Iterable, Iterator

ROOT = Path(__file__).resolve().parent
MAIN = ROOT / "main.tex"
CLS = ROOT / "pkuthesis.cls"
PDF = ROOT / "main.pdf"
LOG = ROOT / ".build" / "main.log"
BLG = ROOT / ".build" / "main.blg"

DEFAULT_GRAPHICS_DIR = "figures/"
IMAGE_EXTS = (".pdf", ".png", ".jpg", ".jpeg", ".eps")

# 网址与抄录命令的参数按原样读入，其中的 % 和 \ 不是注释或命令
RE_OPAQUE = re.compile(
    r"\\(?:url|nolinkurl|href)\s*\{[^}]*\}"
    r"|\\(?:verb\*?|lstinline(?:\[[^\]]*\])?)(?:\{[^}]*\}|([^\sA-Za-z]).*?\1)"
)
RE_VERBATIM_BEGIN = re.compile(r"\\begin\s*\{(verbatim\*?|Verbatim\*?|lstlisting|minted)\}")

RE_INCLUDE = re.compile(r"\\(?:input|include)\s*\{([^}]+)\}")
RE_LABEL = re.compile(r"\\label\s*\{([^}]+)\}")
# lstlisting 的 label 写在环境的可选参数中
RE_LST_LABEL = re.compile(
    r"\\(?:begin\s*\{lstlisting\}|lstinputlisting)\s*\[[^\]]*?\blabel\s*=\s*\{?([^},\]]+)"
)
RE_REF = re.compile(r"\\(?:ref|eqref|pageref|autoref|nameref|subref|cref|Cref)\*?\s*\{([^}]+)\}")
RE_CITE = re.compile(
    r"\\(?:[Cc]ite(?:[pt]|al[pt]|num|author|year(?:par)?)?|ucite|nocite)\*?"
    r"\s*(?:\[[^\]]*\]\s*)*\{([^}]+)\}"
)
RE_BIBLIOGRAPHY = re.compile(r"\\bibliography\s*\{([^}]+)\}")
# 第三组为键后的逗号；全角逗号“，”是常见笔误，BibTeX 不认
RE_BIBKEY = re.compile(r"^\s*@(\w+)\s*[{(]\s*([^,，\s]+)\s*([,，])", re.MULTILINE)
RE_GRAPHICS = re.compile(
    r"\\(?:includegraphics|includepdf)\*?\s*(?:\[[^\]]*\]\s*)*\{((?:[^{}]|\{[^{}]*\})+)\}"
)
RE_GRAPHICSPATH = re.compile(r"\\graphicspath\s*\{((?:\s*\{[^}]*\})+)\s*\}")
RE_MARKER = re.compile(r"\\yellowmark(?:par)?(?![A-Za-z@])|\\(?:textcolor|color)\s*\{red\}")
# 控制序列：控制词（\iffalse）或控制符（\\、\%）
RE_CS = re.compile(r"\\(?:[A-Za-z@]+|.)", re.DOTALL)
# \let\ifdraft\iffalse 中的 \iffalse 只是被赋值，不是条件
RE_LET_TARGET = re.compile(r"\\let\s*\\[A-Za-z@]+\s*=?\s*$")

SLASH_HINT = "（请用 / 分隔路径）"


def rel(path: Path) -> str:
    """仓库内的文件显示相对路径，仓库外的显示绝对路径。"""
    try:
        return path.relative_to(ROOT).as_posix()
    except ValueError:
        return path.as_posix()


@dataclass
class Loc:
    file: Path
    line: int

    def __str__(self) -> str:
        return f"{rel(self.file)}:{self.line}"


@dataclass
class Source:
    """一个源文件的待检查文本，可按字符位置求出原文件中的行号。"""

    path: Path
    text: str
    starts: list[int] = field(init=False, repr=False)

    def __post_init__(self) -> None:
        self.starts = [0, *(m.end() for m in re.finditer("\n", self.text))]

    def loc(self, offset: int) -> Loc:
        return Loc(self.path, bisect_right(self.starts, offset))


@dataclass
class Report:
    problems: int = 0
    hints: int = 0
    lines: list[str] = field(default_factory=list)

    def section(self, title: str, items: list[str], *, ok: str = "无", warn: bool = True) -> None:
        mark = ("✗" if warn else "·") if items else "✓"
        self.lines.append(f"{mark} {title}" + ("" if items else f"：{ok}"))
        self.lines.extend(f"    {s}" for s in items)
        if warn:
            self.problems += len(items)
        else:
            self.hints += len(items)

    def note(self, text: str) -> None:
        self.lines.append(f"! {text}")

    def print(self) -> None:
        print("\n".join(self.lines))


# ---------------------------------------------------------------- 源码解析

def strip_line(line: str) -> str:
    """去掉一行中的注释与抄录内容。\\% 是转义的百分号；\\\\% 是换行命令后接注释。"""
    out: list[str] = []
    i = 0
    while i < len(line):
        c = line[i]
        if c == "%":
            break
        if c == "\\":
            m = RE_OPAQUE.match(line, i)
            if m:
                out.append(" ")
                i = m.end()
            else:
                out.append(line[i:i + 2])
                i += 2
            continue
        out.append(c)
        i += 1
    return "".join(out)


def read_utf8(path: Path) -> tuple[str, bool]:
    """按 UTF-8（可带 BOM）读取文件，返回文本与是否为合法 UTF-8；不合法的字节替换为 U+FFFD。"""
    data = path.read_bytes()
    try:
        return data.decode("utf-8-sig"), True
    except UnicodeDecodeError:
        return data.decode("utf-8", errors="replace"), False


def drop_iffalse(text: str) -> str:
    """把 \\iffalse 到与之配对的 \\fi（或同层的 \\else）之间的内容换成空白，保留换行。

    其间的 \\if… 按嵌套的条件计数；找不到配对的 \\fi 时（如其间有 \\ifthenelse 这类
    不需要 \\fi 的命令）不作处理。
    """
    out: list[str] = []
    done = 0     # text[:done] 已写入 out
    start = -1   # 正在跳过的 \iffalse 的位置，-1 表示不在跳过中
    depth = 0
    for m in RE_CS.finditer(text):
        name = m.group()
        if start < 0:
            if name == "\\iffalse" and not RE_LET_TARGET.search(text, max(0, m.start() - 80), m.start()):
                start, depth = m.start(), 0
        elif name.startswith("\\if"):
            depth += 1
        elif name == "\\fi" and depth:
            depth -= 1
        elif name in ("\\fi", "\\else") and not depth:
            out += [text[done:start], re.sub(r"[^\n]+", " ", text[start:m.end()])]
            done, start = m.end(), -1
    out.append(text[done:])
    return "".join(out)


def strip_tex(text: str) -> str:
    """去掉 tex 源码中的注释、抄录环境的正文与 \\iffalse … \\fi；保留换行，行号与原文件一致。"""
    lines: list[str] = []
    verbatim_end = ""      # 正处于抄录环境中时，为该环境的 \end{…}
    options_open = False   # 抄录环境的可选参数跨行、尚未闭合
    for raw in text.splitlines():
        if verbatim_end and not options_open:
            pos = raw.find(verbatim_end)
            if pos < 0:
                lines.append("")
                continue
            raw = raw[pos + len(verbatim_end):]
            verbatim_end = ""
        line = strip_line(raw)
        if options_open:
            options_open = "]" not in line
        else:
            m = RE_VERBATIM_BEGIN.search(line)
            if m:
                end = f"\\end{{{m.group(1)}}}"
                after = raw[raw.find(m.group(0)) + len(m.group(0)):]
                if end not in after:
                    verbatim_end = end
                    rest = line[m.end():].lstrip()
                    options_open = rest.startswith("[") and "]" not in rest
        lines.append(line)
    return drop_iffalse("\n".join(lines))


def resolve_tex(name: str) -> Path:
    """\\input、\\include 的文件：先查原名，不存在时补 .tex。"""
    path = (ROOT / name).resolve()
    return path if path.is_file() else path.with_name(path.name + ".tex")


def collect_sources(report: Report) -> dict[Path, Source]:
    """从 main.tex 出发，按 \\input / \\include 递归收集参与编译的 tex 文件。"""
    sources: dict[Path, Source] = {}
    missing: list[str] = []
    not_utf8: list[str] = []

    def visit(path: Path) -> None:
        if path in sources:
            return
        text, utf8 = read_utf8(path)
        if not utf8:
            not_utf8.append(f"{rel(path)} 不是 UTF-8 编码，其中的中文会乱码；请另存为 UTF-8")
        src = sources[path] = Source(path, strip_tex(text))
        for m in RE_INCLUDE.finditer(src.text):
            name = m.group(1).strip()
            if not name or "#" in name:
                continue
            if "\\" in name:
                # 含宏的名称无法静态解析；不以 \ 开头、把 \ 换成 / 后能找到文件的，是用 \ 分隔了路径
                target = resolve_tex(name.replace("\\", "/"))
                if not name.startswith("\\") and target.is_file():
                    missing.append(f"{name}  ← {src.loc(m.start())}{SLASH_HINT}")
                    visit(target)
                continue
            target = resolve_tex(name)
            if target.is_file():
                visit(target)
            else:
                missing.append(f"{name}  ← {src.loc(m.start())}")

    if MAIN.is_file():
        visit(MAIN)
    else:
        missing.append(rel(MAIN))
    report.section("缺失的 tex 文件", missing)
    report.section("tex 文件编码", not_utf8, ok="均为 UTF-8")
    return sources


def scan(sources: Iterable[Source], pattern: re.Pattern, split: bool = True) -> Iterator[tuple[str, Loc]]:
    """逐个列出 pattern 第一组捕获的名称；含宏或参数（\\、#）的名称无法静态解析，跳过。"""
    for src in sources:
        for m in pattern.finditer(src.text):
            names = m.group(1).split(",") if split else [m.group(1)]
            for name in names:
                name = name.strip()
                if name and "\\" not in name and "#" not in name:
                    yield name, src.loc(m.start())


def bib_files(sources: dict[Path, Source]) -> dict[Path, Loc]:
    """\\bibliography{a,b} 列出的 bib 文件（扩展名可省略）及其出处。"""
    bibs: dict[Path, Loc] = {}
    for name, loc in scan(sources.values(), RE_BIBLIOGRAPHY):
        if not name.endswith(".bib"):
            name += ".bib"
        bibs.setdefault((ROOT / name).resolve(), loc)
    return bibs


# ---------------------------------------------------------------- 各项检查

def check_refs(sources: dict[Path, Source], report: Report) -> None:
    labels: dict[str, list[Loc]] = defaultdict(list)
    for pattern in (RE_LABEL, RE_LST_LABEL):
        for key, loc in scan(sources.values(), pattern, split=False):
            labels[key].append(loc)

    undefined = [f"{key}  ← {loc}" for key, loc in scan(sources.values(), RE_REF) if key not in labels]
    duplicated = [
        f"{key}  ← " + "，".join(map(str, locs)) for key, locs in labels.items() if len(locs) > 1
    ]
    report.section("未定义的交叉引用", undefined)
    report.section("重复定义的 label", duplicated)


def check_cites(sources: dict[Path, Source], bibs: dict[Path, Loc], report: Report) -> None:
    cites = list(scan(sources.values(), RE_CITE))
    problems: list[str] = []
    entries: list[tuple[str, Loc]] = []
    for path, origin in bibs.items():
        if not path.is_file():
            problems.append(f"{rel(path)} 不存在  ← {origin}")
            continue
        text, utf8 = read_utf8(path)
        if not utf8:
            problems.append(f"{rel(path)} 不是 UTF-8 编码，文献中的中文会乱码；请另存为 UTF-8")
        src = Source(path, text)
        for m in RE_BIBKEY.finditer(text):
            if m.group(1).lower() in {"comment", "string", "preamble"}:
                continue
            key, loc = m.group(2), src.loc(m.start(2))
            entries.append((key, loc))
            if m.group(3) != ",":
                problems.append(f"条目 {key} 的键后使用了全角逗号，应为半角逗号  ← {loc}")
    if cites and not bibs:
        problems.append("源文件中有文献引用，但没有 \\bibliography{…}")
    report.section("bib 文件", problems, ok="、".join(map(rel, bibs)) or "无")

    keys = {key for key, _ in entries}
    lower = {key.lower(): key for key, _ in entries}
    missing = []
    for key, loc in cites:
        if key == "*" or key in keys:
            continue
        hint = f"（bib 中为 {lower[key.lower()]}，大小写不一致）" if key.lower() in lower else ""
        missing.append(f"{key}  ← {loc}{hint}")

    groups: dict[str, list[tuple[str, Loc]]] = defaultdict(list)
    for key, loc in entries:
        groups[key.lower()].append((key, loc))
    duplicated = ["，".join(f"{key}（{loc}）" for key, loc in group)
                  for group in groups.values() if len(group) > 1]

    report.section("bib 中找不到的 cite key", missing)
    report.section("bib 中重复的 key（不区分大小写）", duplicated)


def graphics_dirs(sources: dict[Path, Source]) -> list[Path]:
    """插图搜索路径：各源文件中 \\graphicspath 所列目录的并集，都没有时为 figures/；另加仓库根目录。"""
    dirs = [d for src in sources.values() for m in RE_GRAPHICSPATH.finditer(src.text)
            for d in re.findall(r"\{([^}]*)\}", m.group(1))]
    return list(dict.fromkeys([*((ROOT / d).resolve() for d in dirs or [DEFAULT_GRAPHICS_DIR]), ROOT]))


def resolve_image(name: str, dirs: list[Path]) -> Path | None:
    for d in dirs:
        base = d / name
        for cand in [base, *(base.with_name(base.name + ext) for ext in IMAGE_EXTS)]:
            if cand.is_file():
                return cand.resolve()
    return None


def check_figures(sources: dict[Path, Source], report: Report) -> None:
    dirs = graphics_dirs(sources)
    files = list(sources.values())
    if CLS.is_file():
        files.append(Source(CLS, strip_tex(read_utf8(CLS)[0])))

    used: set[Path] = set()
    missing = []
    for src in files:
        for m in RE_GRAPHICS.finditer(src.text):
            name = m.group(1).strip().replace("{", "").replace("}", "")
            if not name or "#" in name:
                continue
            if "\\" in name:
                # 含宏的名称无法静态解析，只识别用 \ 分隔目录的路径（同 collect_sources）
                found = None if name.startswith("\\") else resolve_image(name.replace("\\", "/"), dirs)
                if found:
                    used.add(found)
                    missing.append(f"{name}  ← {src.loc(m.start())}{SLASH_HINT}")
                continue
            found = resolve_image(name, dirs)
            if found:
                used.add(found)
            else:
                missing.append(f"{name}  ← {src.loc(m.start())}")

    # 搜索路径可能互相包含（figures/ 与 figures/chap3/），每个文件只列一次
    listed = {f for d in dirs if d != ROOT and ROOT in d.parents and d.is_dir()
              for f in d.rglob("*") if f.is_file() and not f.name.startswith(".")}
    unused, others = [], []
    for f in sorted(listed):
        if f.suffix.lower() not in IMAGE_EXTS:
            others.append(rel(f))
        elif f.resolve() not in used:
            unused.append(rel(f))

    report.section("找不到文件的插图", missing)
    report.section("图片目录中未被插入的图片（仅提示）", unused, warn=False)
    report.section("图片目录中的非图片文件（仅提示）", others, warn=False)


def check_markers(sources: dict[Path, Source], report: Report) -> None:
    hits = [f"{src.loc(m.start())}  {m.group(0)}"
            for src in sources.values() for m in RE_MARKER.finditer(src.text)]
    report.section("黄色高亮与红字（仅提示，正式论文中应删除）", hits, warn=False)


# ---------------------------------------------------------------- 编译日志

# 日志由 -file-line-error 生成，错误形如 ./pkuthesis.cls:<行号>: Class pkuthesis Error: …
LOG_PROBLEMS = [
    ("错误", re.compile(r"^(?:! |(?:[A-Za-z]:)?[^\s:(][^:]*\.(?:tex|cls|sty|def|cfg|bbl|clo):\d+: )")),
    ("缺字（当前字体中没有该字符）", re.compile(r"^Missing character: There is no ")),
    ("未定义引用", re.compile(r"(?:Reference|Citation) `[^']+' .*undefined")),
    ("重复 label", re.compile(r"Label `[^']+' multiply defined")),
    ("缺失文件", re.compile(r"File `[^']+' not found")),
]
LOG_HINTS = [
    ("Overfull", re.compile(r"^Overfull \\[hv]box")),
    ("字体替换", re.compile(r"Font shape `[^']+' undefined")),
]
RE_BLG = re.compile(r"^Warning--|didn't find|---line \d+ of file|^I (?:couldn't open|found no)")
RE_BLG_NO_CITATION = re.compile(r"^I found no \\citation commands")

CLASS_WARNING = "Class pkuthesis Warning: "
CLASS_WARNING_CONT = "(pkuthesis)"

RE_LOG_MSG_START = re.compile(r"^(?:LaTeX |Package |Class |! |\./|\(|\)|<|\[|Overfull|Underfull|File:)")


def unwrap_log(text: str) -> list[str]:
    """TeX 日志按 79 列硬折行，把被折断的行接回去；下一行像新消息开头时不接。"""
    out: list[str] = []
    for line in text.splitlines():
        if out and out[-1] and len(out[-1]) % 79 == 0 and not RE_LOG_MSG_START.match(line):
            out[-1] += line
        else:
            out.append(line)
    return out


def class_warnings(lines: list[str]) -> list[str]:
    """文档类 pkuthesis 的警告；以“(pkuthesis)”开头的续行接到同一条中，相同的只列一次。"""
    hits: list[str] = []
    inside = False
    for line in lines:
        if line.startswith(CLASS_WARNING):
            hits.append(line[len(CLASS_WARNING):].strip())
            inside = True
        elif inside and line.startswith(CLASS_WARNING_CONT):
            hits[-1] += line[len(CLASS_WARNING_CONT):].strip()
        else:
            inside = False
    return list(dict.fromkeys(hits))


def check_log(sources: dict[Path, Source], bibs: dict[Path, Loc], report: Report) -> None:
    if not LOG.is_file():
        report.note("没有找到 .build/main.log，跳过日志检查（先编译，或使用 --build）")
        return
    inputs = [*sources, *bibs, CLS, *ROOT.glob("*.bst")]
    newest = max((p.stat().st_mtime for p in inputs if p.is_file()), default=0.0)
    if newest > LOG.stat().st_mtime:
        report.note("源文件在上次编译之后有改动，日志结果可能过时；建议使用 --build")

    lines = unwrap_log(LOG.read_text(encoding="utf-8", errors="replace"))
    for patterns, warn in ((LOG_PROBLEMS, True), (LOG_HINTS, False)):
        for title, pattern in patterns:
            hits = list(dict.fromkeys(l.strip() for l in lines if pattern.search(l)))
            suffix = "" if warn else "（仅提示）"
            report.section(f"编译日志：{title}{suffix}", hits, warn=warn)
    report.section("编译日志：pkuthesis 警告（仅提示）", class_warnings(lines), warn=False)

    if BLG.is_file():
        blg = BLG.read_text(encoding="utf-8", errors="replace").splitlines()
        hits = list(dict.fromkeys(l.strip() for l in blg if RE_BLG.search(l)))
        # 全文还没有引用时 bibtex 报“I found no \citation commands”，latexmk 不视为失败
        no_cite = [l for l in hits if RE_BLG_NO_CITATION.match(l)]
        report.section("bibtex 警告与错误", [l for l in hits if l not in no_cite])
        if no_cite:
            report.section("参考文献表（仅提示）",
                           ["尚无引用，参考文献表为空；写出第一条 \\cite 并重新编译后此提示即消失"], warn=False)


# ---------------------------------------------------------------- 入口

def build() -> bool:
    """运行 latexmk main.tex，返回是否成功。"""
    print("运行 latexmk main.tex …", flush=True)
    start = time.time()
    try:
        result = subprocess.run(["latexmk", "main.tex"], cwd=ROOT,
                                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    except FileNotFoundError:
        print("未找到 latexmk：请确认已安装 TeX 发行版，且 latexmk 在 PATH 中。")
        return False

    ok = result.returncode == 0
    if not PDF.is_file():
        pdf = "未生成"
    elif PDF.stat().st_mtime >= start:
        pdf = "已更新"
    elif ok:
        pdf = "已是最新，无需重新编译"
    else:
        pdf = "未更新（仍是之前编译的结果）"
    status = "成功" if ok else f"失败（返回码 {result.returncode}）"
    print(f"latexmk {status}；main.pdf {pdf}\n")
    return ok


def run(args: argparse.Namespace) -> int:
    build_ok = build() if args.build else True

    report = Report()
    sources = collect_sources(report)
    bibs = bib_files(sources)
    check_refs(sources, report)
    check_cites(sources, bibs, report)
    check_figures(sources, report)
    check_markers(sources, report)
    if not args.no_log:
        check_log(sources, bibs, report)
    report.print()

    verdict = f"发现 {report.problems} 处问题" if report.problems else "未发现问题"
    if report.hints:
        verdict += f"，另有 {report.hints} 条提示"
    if not build_ok:
        verdict += "；编译失败"
    print(f"\n共检查 {len(sources)} 个 tex 文件，{verdict}。")
    return 1 if report.problems or not build_ok else 0


def main() -> int:
    for stream in (sys.stdout, sys.stderr):
        if hasattr(stream, "reconfigure"):
            stream.reconfigure(encoding="utf-8")

    parser = argparse.ArgumentParser(
        description="论文源码自检",
        epilog="退出码：0 未发现问题；1 发现问题或编译失败；2 脚本自身出错或用法错误。",
    )
    parser.add_argument("--build", action="store_true", help="先运行 latexmk main.tex")
    parser.add_argument("--no-log", action="store_true", help="不读取编译日志")
    args = parser.parse_args()

    try:
        return run(args)
    except Exception:
        traceback.print_exc()
        print("\ncheck.py 自身出错，检查未完成（错误详情见上）。", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
