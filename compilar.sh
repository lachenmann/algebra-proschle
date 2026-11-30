#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
for archivo in algebra-proschle expediente antecedentes; do
  if command -v latexmk >/dev/null 2>&1; then
    latexmk -xelatex -interaction=nonstopmode -halt-on-error "$archivo.tex"
  else
    xelatex -interaction=nonstopmode -halt-on-error "$archivo.tex"
    xelatex -interaction=nonstopmode -halt-on-error "$archivo.tex"
  fi
done
