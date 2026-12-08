#!/usr/bin/env bash
# Builds report/CIFAR10_Report.pdf from report.html with headless Chromium.
# Usage: ./build_report.sh "Your Full Name"
set -euo pipefail
cd "$(dirname "$0")"
NAME="${1:-STUDENT_NAME}"
CHROME="${CHROME:-$(ls -d ~/.cache/ms-playwright/chromium_headless_shell-*/chrome-headless-shell-*/chrome-headless-shell 2>/dev/null | head -1)}"
[ -x "$CHROME" ] || CHROME="$(command -v chromium || command -v google-chrome)"
OUT_HTML="$PWD/.build_report.html"
PROFILE="$(mktemp -d)"
trap 'rm -rf "$PROFILE" "$OUT_HTML"' EXIT
python3 - "$NAME" "$OUT_HTML" <<'EOF'
import sys, html
src = open("report.html", encoding="utf-8").read()
if sys.argv[1] != "STUDENT_NAME":
    src = src.replace('<span class="placeholder">STUDENT_NAME</span>', html.escape(sys.argv[1]))
open(sys.argv[2], "w", encoding="utf-8").write(src)
EOF
timeout 90 "$CHROME" --no-sandbox --disable-gpu --no-pdf-header-footer --user-data-dir="$PROFILE" \
  --run-all-compositor-stages-before-draw --virtual-time-budget=5000 \
  --print-to-pdf="$PWD/CIFAR10_Report.pdf" "file://$OUT_HTML" 2>/dev/null
echo "wrote $PWD/CIFAR10_Report.pdf"
