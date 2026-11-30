#!/usr/bin/env python3
"""Video banner alternatives for Manuscripts by T (PIL, 1600x520, 30fps, 6s).
V1 Nordic animated (the chosen static, in motion).
V2 Overlap animated (the letterhead mark assembles itself).
V3 Pastel drift (the pastel field breathes; seamless loop).
Fonts: Inter / IBM Plex Serif, SIL OFL 1.1, from the local font folder."""
import math
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFont

FD = os.path.expanduser("~/workspace/zeta3d-scratch/fonts/")
OUT = os.path.expanduser("~/workspace/zeta3d-scratch/vid/")
W, H, FPS, N = 1600, 520, 30, 180
BLUE, ORANGE, GREEN = (86, 180, 233), (230, 159, 0), (0, 158, 115)
INK = (23, 48, 62)
GREY = (104, 121, 138)
HAIR = (185, 200, 210)

def font(name, size):
    return ImageFont.truetype(FD + name, size)

INTER6 = font("inter-600.ttf", 64)
INTER6S = font("inter-600.ttf", 29)
INTER4S = font("inter-400.ttf", 29)
INTER4C = font("inter-400.ttf", 27)
SERIF6 = font("ibm-plex-serif-600.ttf", 66)

def ease(t):
    t = max(0.0, min(1.0, t))
    return t * t * (3 - 2 * t)

def ease_back(t):
    t = max(0.0, min(1.0, t))
    c = 1.70158
    return 1 + (c + 1) * (t - 1) ** 3 + c * (t - 1) ** 2

def clamp01(x):
    return max(0.0, min(1.0, x))

def tracked(draw, xy, text, fnt, fill, tracking=6):
    x, y = xy
    for ch in text:
        draw.text((x, y), ch, font=fnt, fill=fill)
        x += draw.textlength(ch, font=fnt) + tracking
    return x

def text_layer(size=(W, H)):
    return Image.new("RGBA", size, (0, 0, 0, 0))

def fade(img, alpha):
    if alpha >= 0.999:
        return img
    a = img.split()[3].point(lambda v: int(v * max(0.0, alpha)))
    img.putalpha(a)
    return img

def loop_fade(i, base):
    a = clamp01(i / 10) * clamp01((N - 1 - i) / 12)
    return fade(base, a) if a < 0.999 else base

# ---------------- V1 Nordic ----------------
def nordic(i):
    img = Image.new("RGBA", (W, H), (237, 242, 245, 255))
    d = ImageDraw.Draw(img)
    # Main text is present at full strength from the first frame: no fade.
    d.text((84, 168), "Manuscripts by T", font=INTER6, fill=INK + (255,))
    tracked(d, (86, 292), "CLAIMS CHECKED IN LEAN", INTER4S, GREY + (255,), 7)
    tracked(d, (86, 344), "CC BY 4.0", INTER4S, GREY + (255,), 7)
    for k, c in enumerate([BLUE, ORANGE, GREEN]):
        y = [172, 264, 356][k]
        t = ease(clamp01((i - 16 - k * 20) / 30))
        if t > 0:
            d.line([1010, y, 1010 + 460 * t, y], fill=HAIR + (255,), width=3)
        s = ease_back(clamp01((i - 44 - k * 20) / 12))
        if s > 0:
            half = 11 * s
            d.rectangle([1489 - half, y - half, 1489 + half, y + half], fill=c + (255,))
    return img

# ---------------- V2 Overlap ----------------
FINAL = [(-44, -25, BLUE), (44, -25, ORANGE), (0, 35, GREEN)]
def overlap_v(i):
    img = Image.new("RGBA", (W, H), (251, 250, 247, 255))
    d = ImageDraw.Draw(img)
    d.rectangle([0, 24, 1060, 29], fill=INK + (255,))
    d.rectangle([1060, 24, 1600, 29], fill=ORANGE + (255,))
    lay = text_layer(); dl = ImageDraw.Draw(lay)
    dl.text((80, 178), "Manuscripts by T", font=SERIF6, fill=INK + (255,))
    tracked(dl, (82, 292), "CLAIMS CHECKED IN LEAN  ·  CC BY 4.0", INTER6S, (90, 107, 118, 255), 5)
    img.alpha_composite(fade(lay, ease(clamp01(i / 22))))
    cx, cy, r = 1330, 252, 104
    lay = text_layer(); dl = ImageDraw.Draw(lay)
    appear = ease(clamp01((i - 8) / 20))
    glide = ease(clamp01((i - 34) / 58))
    for dx, dy, c in FINAL:
        sx, sy = dx * 2.7, dy * 2.7 - 30
        x = cx + sx + (dx - sx) * glide
        y = cy + sy + (dy - sy) * glide
        dl.ellipse([x - r, y - r, x + r, y + r], outline=c + (255,), width=5)
    img.alpha_composite(fade(lay, appear))
    disc_a = ease(clamp01((i - 94) / 24))
    if disc_a > 0:
        lay = text_layer(); dl = ImageDraw.Draw(lay)
        dl.ellipse([cx - 35, cy - 35, cx + 35, cy + 35], fill=INK + (int(38 * disc_a),))
        img.alpha_composite(lay)
    cap_a = ease(clamp01((i - 112) / 22))
    if cap_a > 0:
        lay = text_layer(); dl = ImageDraw.Draw(lay)
        cap = "the safe set is the overlap"
        wpx = dl.textlength(cap, font=INTER4C)
        dl.text((cx - wpx / 2, 408), cap, font=INTER4C, fill=(90, 107, 118, 255))
        img.alpha_composite(fade(lay, cap_a))
    return loop_fade(i, img)

# ---------------- V3 Pastel drift ----------------
GW, GH = 200, 65
yy, xx = np.mgrid[0:GH, 0:GW]
def pastel_field(i):
    ph = 2 * math.pi * i / N
    grid = np.ones((GH, GW, 3))
    def wash(cx, cy, r, target, a):
        g = np.exp(-(((xx - cx) ** 2) + ((yy - cy) ** 2) * 2.2) / (2 * r * r)) * a
        for k in range(3):
            grid[:, :, k] = grid[:, :, k] * (1 - g) + target[k] * g
    wash(24 + 7 * math.sin(ph), 10 + 4 * math.cos(ph), 26, (0.62, 0.82, 0.97), 0.75)
    wash(136 + 8 * math.cos(ph + 1.3), 54 + 4 * math.sin(ph + 1.3), 30, (0.66, 0.92, 0.80), 0.75)
    wash(92 + 9 * math.sin(ph + 2.6), 8 + 5 * math.cos(ph + 2.6), 22, (0.99, 0.85, 0.58), 0.65)
    arr = (np.clip(grid, 0, 1) * 255).astype(np.uint8)
    return Image.fromarray(arr, "RGB").resize((W, H), Image.BICUBIC).convert("RGBA")

def pastel(i):
    img = pastel_field(i)
    d = ImageDraw.Draw(img)
    d.rectangle([84, 196, 206, 318], outline=INK + (255,), width=4)
    tw = d.textlength("T", font=INTER6)
    d.text((145 - tw / 2, 222), "T", font=INTER6, fill=INK + (255,))
    d.text((242, 208), "Manuscripts by T", font=font("inter-800.ttf", 66), fill=INK + (255,))
    tracked(d, (244, 306), "CLAIMS CHECKED IN LEAN  ·  CC BY 4.0", INTER6S, (61, 79, 92, 255), 5)
    return loop_fade(i, img)

JOBS = [("v1-nordic", nordic), ("v2-overlap", overlap_v), ("v3-pastel", pastel)]
for name, fn in JOBS:
    folder = os.path.join(OUT, name)
    os.makedirs(folder, exist_ok=True)
    for i in range(N):
        fn(i).convert("RGB").save(os.path.join(folder, f"f{i:03d}.png"))
    print("rendered", name)
print("all frames done")
