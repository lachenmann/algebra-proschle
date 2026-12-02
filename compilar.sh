#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
for pasada in 1 2; do
    xelatex -interaction=nonstopmode -halt-on-error edicion-manual.tex
done
