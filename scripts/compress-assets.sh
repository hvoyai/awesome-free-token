#!/usr/bin/env bash
# 把 README 用的截图压小, 文件名不变, 方便别人在浏览器里直接打开.
#
#   scripts/compress-assets.sh               # 默认压 assets/, 最大宽度 1400px
#   scripts/compress-assets.sh assets 1200   # 指定目录和最大宽度
#
# 做法: 宽于上限的等比缩到上限, 去掉元数据, PNG 量化到 256 色后重压.
# 截图类图片这样能小一个数量级, 文字依然清晰. 压完不比原来小就保留原图.
# 依赖: ImageMagick 7 (brew install imagemagick)
set -euo pipefail

DIR="${1:-assets}"
MAX_W="${2:-1400}"
MIN_BYTES=$((300 * 1024))   # 没超宽又小于 300KB 的, 认为已经够小, 跳过

if ! command -v magick >/dev/null 2>&1; then
  echo "缺少 ImageMagick, 先装: brew install imagemagick" >&2
  exit 1
fi

[ -d "$DIR" ] || { echo "目录不存在: $DIR" >&2; exit 1; }

size_of()  { stat -f%z "$1" 2>/dev/null || stat -c%s "$1"; }
width_of() { magick identify -format '%w' "$1" 2>/dev/null || echo 0; }
human()    { awk -v b="$1" 'BEGIN{ if (b >= 1048576) printf "%.1fMB", b/1048576; else printf "%dKB", b/1024 }'; }

shopt -s nullglob nocaseglob
changed=0

for src in "$DIR"/*.png "$DIR"/*.jpg "$DIR"/*.jpeg; do
  before=$(size_of "$src")
  w=$(width_of "$src")
  if [ "$w" -le "$MAX_W" ] && [ "$before" -le "$MIN_BYTES" ]; then
    echo "跳过 $(basename "$src") — 已经够小 (${w}px, $(human "$before"))"
    continue
  fi

  tmp="${src%.*}.tmp.${src##*.}"
  case "$src" in
    *.png|*.PNG)
      magick "$src" -resize "${MAX_W}x>" -strip -colors 256 -depth 8 \
        -define png:compression-level=9 "$tmp"
      ;;
    *)
      magick "$src" -resize "${MAX_W}x>" -strip -interlace Plane -quality 82 "$tmp"
      ;;
  esac

  after=$(size_of "$tmp")
  if [ "$after" -ge "$before" ]; then
    echo "保留 $(basename "$src") — 压了反而更大 ($(human "$before"))"
    rm -f "$tmp"
    continue
  fi

  mv "$tmp" "$src"
  pct=$(( 100 - after * 100 / before ))
  echo "$(basename "$src"): $(human "$before") → $(human "$after")  (-${pct}%)"
  changed=$(( changed + 1 ))
done

echo "完成, 处理了 $changed 个文件."
