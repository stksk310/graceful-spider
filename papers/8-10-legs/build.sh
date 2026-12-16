#!/bin/sh
# Build main.pdf (requires pdflatex and bibtex, e.g. TeX Live).
set -e
cd "$(dirname "$0")"
pdflatex -interaction=nonstopmode -halt-on-error main.tex >/dev/null
bibtex main >/dev/null
pdflatex -interaction=nonstopmode -halt-on-error main.tex >/dev/null
pdflatex -interaction=nonstopmode -halt-on-error main.tex >/dev/null
rm -f main.aux main.blg main.log main.out   # main.bbl is kept: arXiv needs it
echo "built $(pwd)/main.pdf"
