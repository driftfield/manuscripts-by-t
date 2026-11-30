#!/usr/bin/env python3
"""Banner for the Manuscripts by T repo: the Nordic design.

Pale grey-blue ground, Inter wordmark, three hairlines ending in
palette squares. Deliberately generic: no paper count, no cluster
labels, so it stays true as the collection grows and widens.

Fonts: Inter (SIL Open Font License 1.1), weights 400 and 600,
expected as inter-400.ttf / inter-600.ttf in ./fonts/ or in
~/workspace/zeta3d-scratch/fonts/. Palette matches the paper figures.
Output: banner.png beside this script, 1600x520."""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
from matplotlib.patches import Rectangle
import glob
import os

HERE = os.path.dirname(os.path.abspath(__file__))
candidates = [os.path.join(HERE, "fonts"), os.path.expanduser("~/workspace/zeta3d-scratch/fonts")]
FD = next((d for d in candidates if glob.glob(os.path.join(d, "inter-*.ttf"))), candidates[0])
for f in glob.glob(os.path.join(FD, "inter-*.ttf")):
    fm.fontManager.addfont(f)
INTER = fm.FontProperties(fname=os.path.join(FD, "inter-400.ttf"))
INTER6 = fm.FontProperties(fname=os.path.join(FD, "inter-600.ttf"))
BLUE, ORANGE, GREEN = "#56B4E9", "#E69F00", "#009E73"
INK = "#17303E"
W, H = 1600, 520

def spaced(s):
    return "\u2009\u2009\u2009".join("\u2009".join(list(w)) for w in s.split(" "))

fig = plt.figure(figsize=(W / 100, H / 100), dpi=100)
ax = fig.add_axes([0, 0, 1, 1]); ax.set_xlim(0, W); ax.set_ylim(0, H); ax.axis("off")
ax.add_patch(Rectangle((0, 0), W, H, color="#EDF2F5"))
ax.text(84, 306, "Manuscripts by T", color=INK, fontproperties=INTER6, fontsize=45, va="center")
ax.text(86, 210, spaced("CLAIMS CHECKED IN LEAN"), color="#68798A", fontproperties=INTER, fontsize=14.5, va="center")
ax.text(86, 158, spaced("CC BY 4.0"), color="#68798A", fontproperties=INTER, fontsize=14.5, va="center")
for i, c in enumerate([BLUE, ORANGE, GREEN]):
    y = 348 - i * 92
    ax.plot([1010, 1470], [y, y], color="#B9C8D2", lw=1.6)
    ax.add_patch(Rectangle((1478, y - 11), 22, 22, color=c))
fig.savefig(os.path.join(HERE, "banner.png"))
print("banner written")
