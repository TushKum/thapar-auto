#!/usr/bin/env bash
# Builds every report and slide deck to PDF with Tectonic (https://tectonic-typesetting.github.io).
# Each folder is self-contained (style + figures copied in) so it can also be uploaded to Overleaf
# and compiled there with the XeLaTeX compiler.
set -euo pipefail
cd "$(dirname "$0")"
UML=uml; G=gantt/gantt.png; S=screenshots
for d in proposal prototype final; do
  mkdir -p $d/figures
  cp latex/thapar-report.sty latex/thapar-beamer.sty $d/
  cp $G $d/figures/
  for f in $UML/*/*.png; do cp "$f" $d/figures/; done
done
cp $S/*.jpg final/figures/
for d in proposal prototype final; do
  for t in $d/*.tex; do
    [ -e "$t" ] || continue
    echo "== $t"
    (cd $d && tectonic -X compile "$(basename "$t")" 2>&1 | grep -E "^error|Writing" || true)
  done
done
