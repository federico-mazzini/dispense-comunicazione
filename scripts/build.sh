#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
mkdir -p dist/aziendale dist/tecnologie

compila() {
  local sorgente="$1" destinazione="$2"
  rm -f "$destinazione"
  typst compile --root . "$sorgente" "$destinazione"
  test -s "$destinazione"
}

compila src/aziendale/dispense/main.typ dist/aziendale/dispense-comunicazione.pdf
for nome in slide-comunicazione slide-comunicazione-aziendale modalita-comunicazione; do
  compila "src/aziendale/slide/$nome.typ" "dist/aziendale/$nome.pdf"
done

for nome in comunicazione-media-societa evoluzione-dei-media rivoluzione-digitale; do
  compila "src/tecnologie/slide/$nome.typ" "dist/tecnologie/$nome.pdf"
done
