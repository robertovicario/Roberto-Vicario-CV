#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
shopt -s nullglob
rm -rf -- dist
mkdir -p -- dist
for tex in src/core/*.tex; do
    latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=out "$tex"
    stem=${tex##*/}
    stem=${stem%.tex}
    name=$(printf '%s' "$stem" | LC_ALL=C tr '[:lower:]' '[:upper:]')
    mv -- "out/${stem}.pdf" "dist/Roberto-Vicario-${name}.pdf"
done
open dist

# -------------------------
