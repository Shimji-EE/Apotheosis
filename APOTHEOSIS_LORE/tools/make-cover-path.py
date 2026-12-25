# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Shimji
"""Make illustrations/cover-art-path.tex from illustrations/cover-art.png.

The title page prints its text white where it sits on the art and black where
it sits on the paper. LaTeX needs the outline of the art for that, and this
script traces it from the PNG's transparency.

    pip install pillow numpy opencv-python-headless
    python tools/make-cover-path.py            (run from the template folder)

Page size is 6 x 9 in; change PAGE_W / PAGE_H (in points, 72 per inch) for
the [pocket] size (360 x 576).
"""
import numpy as np, cv2
from PIL import Image

PAGE_W, PAGE_H = 432, 648
THRESHOLD = 200   # 0-255: alpha above this counts as "on the art"

alpha = Image.open("illustrations/cover-art.png").convert("RGBA").getchannel("A")
w, h = alpha.size
m = np.asarray(alpha.resize((max(1, w // 3), max(1, h // 3)), Image.LANCZOS), dtype=np.uint8)
m = cv2.GaussianBlur(m, (0, 0), 1.0)
b = (m > THRESHOLD).astype(np.uint8) * 255
b = cv2.morphologyEx(b, cv2.MORPH_CLOSE, np.ones((3, 3), np.uint8))
contours, _ = cv2.findContours(b, cv2.RETR_CCOMP, cv2.CHAIN_APPROX_NONE)
H, W = b.shape
unit = PAGE_H / H                 # art is scaled to the full page height
xoff = (PAGE_W - W * unit) / 2    # and centred
parts = []
for c in contours:
    if cv2.contourArea(c) < 60:
        continue
    c = cv2.approxPolyDP(c, 0.8, True)[:, 0, :]
    if len(c) >= 3:
        parts.append("--".join("(%.2fbp,%.2fbp)" % (xoff + x * unit, -y * unit) for x, y in c) + "--cycle")
with open("illustrations/cover-art-path.tex", "w") as f:
    f.write("% generated from cover-art.png: outline of the art for the title page\n")
    f.write("\\gdef\\msartpath{" + " ".join(parts) + "}\n")
print(len(parts), "outlines written")
