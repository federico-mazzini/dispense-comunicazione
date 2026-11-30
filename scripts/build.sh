#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."
mkdir -p dist
# Rimuove solo gli output di questa build: un errore non lascia un vecchio PDF pubblicabile.
rm -f dist/dispense-comunicazione.pdf dist/slide-comunicazione.pdf dist/slide-comunicazione-aziendale.pdf dist/modalita-comunicazione.pdf
typst compile --root . src/dispense/main.typ dist/dispense-comunicazione.pdf
test -s dist/dispense-comunicazione.pdf
typst compile --root . src/slide/slide-comunicazione.typ dist/slide-comunicazione.pdf
test -s dist/slide-comunicazione.pdf
typst compile --root . src/slide/slide-comunicazione-aziendale.typ dist/slide-comunicazione-aziendale.pdf
test -s dist/slide-comunicazione-aziendale.pdf
typst compile --root . src/slide/modalita-comunicazione.typ dist/modalita-comunicazione.pdf
test -s dist/modalita-comunicazione.pdf
