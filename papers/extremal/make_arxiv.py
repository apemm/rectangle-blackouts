"""Build the arXiv package of the extremal paper from the journal source.

The repository source uses the style of the Electronic Journal of Combinatorics
(e-jc.sty). The arXiv version uses the standard article class instead, with no
journal footer, dateline or copyright line. Run from this folder, after building
the paper and the supplement with pdflatex and bibtex:

    py make_arxiv.py OUTDIR

OUTDIR receives blackouts_extremal.tex, the sections, the .bbl file, the supplement
as anc/supplement.pdf, and arxiv_extremal.tar.gz with all of them.
"""
import os
import re
import shutil
import sys
import tarfile

HERE = os.path.dirname(os.path.abspath(__file__))

PREAMBLE = r"""\usepackage[letterpaper,margin=1in]{geometry}
\usepackage{amsmath,amssymb,amsthm}
\usepackage{xcolor}
\usepackage[colorlinks=true,citecolor=black,linkcolor=black,urlcolor=blue]{hyperref}
\renewcommand{\geq}{\geqslant}
\renewcommand{\leq}{\leqslant}
\renewcommand{\ge}{\geqslant}
\renewcommand{\le}{\leqslant}
\theoremstyle{plain}
\newtheorem{theorem}{Theorem}
\newtheorem{lemma}[theorem]{Lemma}
\newtheorem{corollary}[theorem]{Corollary}
\newtheorem{proposition}[theorem]{Proposition}
\theoremstyle{definition}
\newtheorem{definition}[theorem]{Definition}
\newtheorem{example}[theorem]{Example}
\newtheorem{conjecture}[theorem]{Conjecture}
\newtheorem{question}[theorem]{Question}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}"""


def sub_once(pattern, repl, s, flags=0):
    new, n = re.subn(pattern, lambda m: repl, s, count=1, flags=flags)
    if n != 1:
        sys.exit("make_arxiv: pattern not found: " + pattern[:60])
    return new


def convert(src):
    s = src.replace("\r\n", "\n")
    s = sub_once(r"\\documentclass\[12pt\]\{article\}", r"\documentclass[11pt]{article}", s)
    s = sub_once(r"\\usepackage\[amsmath\]\{e-jc\}", PREAMBLE, s)
    # The switch between the arXiv and journal footers, and the journal fields.
    s = sub_once(r"% Set \\arxivtrue.*?\n\\fi\n", "", s, flags=re.S)
    msc = re.search(r"\\MSC\{([^}]*)\}\n", s)
    if not msc:
        sys.exit("make_arxiv: no \\MSC line")
    s = s.replace(msc.group(0), "")
    s = sub_once(r"\\Copyright\{[^\n]*\}\n", "", s)
    s = sub_once(r"\\authortext\{\}\{(.*?)\(\\email\{([^}]*)\}\)\.\}\n",
                 "", s, flags=re.S)
    aff = re.search(r"Department of Mathematics[^\n(]*(?:\n[^\n(]*)?", src.replace("\r\n", "\n"))
    email = re.search(r"\\email\{([^}]*)\}", src).group(1)
    affiliation = " ".join(aff.group(0).split()).rstrip()
    name = re.search(r"\\author\{([^}]*)\}\n", s).group(1)
    s = sub_once(r"\\author\{([^}]*)\}\n",
                 "\\author{" + name + "\\\\[2pt]\n\\small " + affiliation + "\\\\\n"
                 + "\\small\\texttt{" + email + "}}\n\\date{}\n", s)
    s = sub_once(r"\\end\{abstract\}\n",
                 "\\end{abstract}\n\n\\noindent\\textit{Mathematics Subject Classification.} "
                 + msc.group(1) + "\n", s)
    s = s.replace("\\SquashBibFurther\n", "")
    for bad in ("e-jc", "\\Copyright", "\\dateline", "\\MSC", "\\authortext", "\\ifarxiv"):
        if bad in s:
            sys.exit("make_arxiv: leftover " + bad)
    return s


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    out = os.path.abspath(sys.argv[1])
    os.makedirs(os.path.join(out, "sections"), exist_ok=True)
    os.makedirs(os.path.join(out, "anc"), exist_ok=True)
    src = open(os.path.join(HERE, "blackouts_extremal.tex"), encoding="utf-8").read()
    open(os.path.join(out, "blackouts_extremal.tex"), "w", encoding="utf-8", newline="\n").write(convert(src))
    used = re.findall(r"\\input\{sections/([^}]*)\}", src)
    for name in used:
        shutil.copy(os.path.join(HERE, "sections", name + ".tex"), os.path.join(out, "sections"))
    shutil.copy(os.path.join(HERE, "blackouts_extremal.bbl"), out)
    shutil.copy(os.path.join(HERE, "supplement.pdf"), os.path.join(out, "anc", "supplement.pdf"))
    files = ["blackouts_extremal.tex", "blackouts_extremal.bbl", "anc/supplement.pdf"] + \
        ["sections/" + n + ".tex" for n in used]
    with tarfile.open(os.path.join(out, "arxiv_extremal.tar.gz"), "w:gz") as tar:
        for f in files:
            tar.add(os.path.join(out, f), arcname=f)
    print("wrote", len(files), "files to", out)


if __name__ == "__main__":
    main()
