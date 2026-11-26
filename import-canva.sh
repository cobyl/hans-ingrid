#!/usr/bin/env bash
# Import fresh Canva exports into assets/ with the names index.html expects.
#
#   ./import-canva.sh PNGS.zip            # all pages as PNG (Share → Download → PNG → All)
#   ./import-canva.sh page1.mp4 1         # a single page exported as MP4
#   ./import-canva.sh page4.mp4 4
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p assets

src="${1:?usage: $0 <file.zip | file.mp4 PAGE>}"
case "$src" in
  *.zip)
    tmp=$(mktemp -d)
    unzip -q -o "$src" -d "$tmp"
    for f in "$tmp"/*.png; do
      n=$(basename "$f" .png)
      mv "$f" "assets/page-$n.png"
      echo "assets/page-$n.png"
    done
    rm -rf "$tmp"
    ;;
  *.mp4)
    page="${2:?page number required for mp4}"
    mv "$src" "assets/page-$page.mp4"
    echo "assets/page-$page.mp4"
    ;;
  *) echo "unsupported file: $src" >&2; exit 1 ;;
esac
