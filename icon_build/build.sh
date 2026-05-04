#!/usr/bin/env bash
# Regenerate keylayout/PolishColemakCapital.icns from icon.svg.
#
# Requires: rsvg-convert (brew install librsvg), Python 3 with Pillow,
#           iconutil (Apple developer tool, ships with macOS).
#
# Run from repo root:  ./icon_build/build.sh
set -euo pipefail

cd "$(dirname "$0")"

rm -rf PolishColemakCapital.iconset PolishColemakCapital.icns iconset_*.png
mkdir -p PolishColemakCapital.iconset

for sz in 16 32 64 128 256 512 1024; do
  rsvg-convert -w "$sz" -h "$sz" icon.svg -o "iconset_${sz}.png"
done

# Convert RGBA → grayscale+alpha so macOS recognises the icon as a template
# image (so it tints per theme/selection state in any context that supports it).
python3 to_grayscale.py iconset_*.png

cp iconset_16.png   PolishColemakCapital.iconset/icon_16x16.png
cp iconset_32.png   PolishColemakCapital.iconset/icon_16x16@2x.png
cp iconset_32.png   PolishColemakCapital.iconset/icon_32x32.png
cp iconset_64.png   PolishColemakCapital.iconset/icon_32x32@2x.png
cp iconset_128.png  PolishColemakCapital.iconset/icon_128x128.png
cp iconset_256.png  PolishColemakCapital.iconset/icon_128x128@2x.png
cp iconset_256.png  PolishColemakCapital.iconset/icon_256x256.png
cp iconset_512.png  PolishColemakCapital.iconset/icon_256x256@2x.png
cp iconset_512.png  PolishColemakCapital.iconset/icon_512x512.png
cp iconset_1024.png PolishColemakCapital.iconset/icon_512x512@2x.png

iconutil -c icns PolishColemakCapital.iconset -o PolishColemakCapital.icns
cp PolishColemakCapital.icns ../keylayout/PolishColemakCapital.icns

echo "Built ../keylayout/PolishColemakCapital.icns"
