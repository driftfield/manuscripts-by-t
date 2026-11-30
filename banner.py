#!/usr/bin/env python3
"""Banner for the Manuscripts by T repo. Flat, typographic, drawn from
the collection's own structure: three strata for the three problems
(Training, Correction, Protection), each carrying the small nodes of
individual manuscripts. Palette matches the paper figures."""
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyBboxPatch
import matplotlib.font_manager as fm

W, H = 1600, 520
BG = "#0B1B29"
INK = "#F2EDE4"
MUTED = "#9FB4C4"
BANDS = [("TRAINING", "#56B4E9", 9), ("CORRECTION", "#E69F00", 5), ("PROTECTION", "#009E73", 5)]

fig = plt.figure(figsize=(W / 100, H / 100), dpi=100)
ax = fig.add_axes([0, 0, 1, 1]); ax.set_xlim(0, W); ax.set_ylim(0, H); ax.axis("off")
ax.add_patch(plt.Rectangle((0, 0), W, H, color=BG))

# faint dot field on the right half, like a star chart of small facts
import random
random.seed(19)
for _ in range(130):
    x = random.uniform(760, 1560); y = random.uniform(30, 490)
    ax.plot(x, y, ".", color="#FFFFFF", ms=1.6, alpha=random.uniform(0.04, 0.13))

# title block
ax.text(72, 356, "Manuscripts by T", color=INK, fontsize=49, fontweight="bold", va="center")
ax.add_patch(plt.Rectangle((76, 292), 210, 5, color="#E69F00"))
ax.text(74, 238, "The governance of AI agents", color=INK, fontsize=25, va="center")
ax.text(74, 178, "Nineteen manuscripts · claims checked in Lean · CC BY 4.0",
        color=MUTED, fontsize=16.5, va="center")

# strata bands on the right
x0, x1 = 852, 1335
ys = [372, 262, 152]
for (label, colour, count), y in zip(BANDS, ys):
    # segmented band: manuscript-sized blocks with gaps
    seg_w = (x1 - x0) / count
    for i in range(count):
        x = x0 + i * seg_w + 3
        ax.add_patch(FancyBboxPatch((x, y - 15), seg_w - 14, 30,
                     boxstyle="round,pad=0,rounding_size=7",
                     facecolor=colour, edgecolor="none", alpha=0.88))
    ax.plot([x0 - 26], [y], "o", color=colour, ms=9)
    ax.text(x1 + 28, y, label, color=colour, fontsize=17.5, fontweight="bold",
            va="center", ha="left")

fig.savefig("/home/hatch/workspace/manuscripts-staging/banner.png")
print("banner written")
