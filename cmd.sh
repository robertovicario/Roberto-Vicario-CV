#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
shopt -s nullglob
rm -rf -- dist
mkdir -p -- dist
for tex in *.tex; do
    latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=out "$tex"
    name=$(printf '%s' "${tex%.tex}" | LC_ALL=C tr '[:lower:]' '[:upper:]')
    mv -- "out/${tex%.tex}.pdf" "dist/Roberto-Vicario-${name}.pdf"
done
open dist

# -------------------------
