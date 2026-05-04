#!/usr/bin/env python3
"""Convert RGBA PNGs to grayscale+alpha (LA mode) so macOS treats the
resulting .icns as a template image and re-tints it per context."""
import sys
from PIL import Image

for path in sys.argv[1:]:
    img = Image.open(path)
    if img.mode != "RGBA":
        img = img.convert("RGBA")
    # Convert to LA: 8-bit grayscale + 8-bit alpha
    img = img.convert("LA")
    img.save(path, "PNG", optimize=True)
    print(f"converted {path} → {img.mode}")
