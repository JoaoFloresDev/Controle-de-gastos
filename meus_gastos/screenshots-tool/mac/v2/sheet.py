#!/usr/bin/env python3
"""sheet.py <out root> <locale> <png>: 3x2 reading sheet of the 5 prints of one locale."""
import sys
from PIL import Image
root, loc, dst = sys.argv[1:4]
ims = [Image.open(f"{root}/{loc}/0{i}.png").convert("RGB").resize((960, 600)) for i in range(1, 6)]
s = Image.new("RGB", (960 * 3 + 40, 600 * 2 + 30), "white")
for i, im in enumerate(ims):
    s.paste(im, ((i % 3) * 980, (i // 3) * 630))
s.save(dst)
