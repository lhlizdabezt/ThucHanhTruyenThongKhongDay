"""Plot the fixed-run Lab 5 results from the archived CSV."""

from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
from matplotlib.ticker import FuncFormatter

ROOT = Path(__file__).resolve().parents[1]
data = np.loadtxt(ROOT / "docs/lab-05-svd.csv", delimiter=",", skiprows=1)
snr, both, active, bits, rate, reference, expected_rate = data.T
if not (data.shape == (12, 7) and np.all(np.isfinite(data))):
    raise ValueError("Expected 12 rows with seven finite values each.")
if not np.all((20000 <= bits) & (bits <= 40000)):
    raise ValueError("Active-bit count outside the simulated range.")
if not (np.max(abs(both - reference)) < 0.015 and np.max(abs(rate - expected_rate)) < 0.08):
    raise ValueError("Check the SVD reference comparison.")

ink, blue, ochre = "#1c3341", "#006e78", "#a44912"
with plt.rc_context({"font.size": 12, "text.color": ink, "axes.labelcolor": ink,
                     "axes.edgecolor": "#9aa8b3", "xtick.color": ink, "ytick.color": ink}):
    fig, axes = plt.subplots(1, 2, figsize=(11.6, 4.8), layout="constrained")
    for ax, title in zip(axes, ["Decisions in error", "Spatial modes carrying a bit"]):
        ax.set_title(title, color=ink, loc="left", weight="bold", pad=14)
        ax.set_xlabel("Nominal SNR (dB)")
        ax.set_xticks([5, 10, 15, 20, 25])
        ax.spines[["right", "top"]].set_visible(False)
        ax.grid(axis="y", color="#dbe4e8", linewidth=0.8)
        ax.set_axisbelow(True)
        ax.yaxis.set_major_formatter(FuncFormatter(lambda x, _: f"{100*x:g}%"))
    axes[0].plot(snr, both, color=ochre, marker="s", lw=2.2, label="Both bit slots")
    axes[0].plot(snr, active, color=blue, marker="o", lw=2.2, label="Active modes only")
    axes[0].set_ylim(0, 0.27)
    axes[0].legend(loc="upper right", frameon=False)
    axes[1].plot(snr, bits / 40000, color=blue, marker="o", lw=2.2)
    axes[1].set_ylim(0.5, 1.03)
    axes[1].set_yticks(np.arange(0.5, 1.01, 0.1))
    fig.savefig(ROOT / "assets/plots/lab-05-svd.png", dpi=125)
