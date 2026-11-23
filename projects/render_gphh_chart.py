"""Render the electric fleet dispatch case study chart from its published CSV."""

import csv
from math import log
from pathlib import Path
from xml.sax.saxutils import escape

ROOT = Path(__file__).resolve().parent
INK, MUTED = "#182b3b", "#435466"
TUNED, SHARED = "#175d83", "#a13659"
WIDTH, HEIGHT = 880, 492


def label(x, y, text, *, fill=INK, size=14, weight=400, anchor="start"):
    return (
        f'<text x="{x}" y="{y}" fill="{fill}" font-size="{size}" '
        f'font-weight="{weight}" text-anchor="{anchor}">{escape(text)}</text>'
    )


def line(x1, y1, x2, y2, *, stroke="#d9e1e8", dash="none"):
    return (
        f'<line x1="{x1:.2f}" y1="{y1:.2f}" x2="{x2:.2f}" y2="{y2:.2f}" '
        f'stroke="{stroke}" stroke-dasharray="{dash}"/>'
    )


def circle(x, y):
    return f'<circle cx="{x:.2f}" cy="{y}" r="4.6" fill="{TUNED}"/>'


def diamond(x, y):
    points = [(x, y - 5.6), (x + 5.6, y), (x, y + 5.6), (x - 5.6, y)]
    coords = " ".join(f"{px:.2f},{py:.2f}" for px, py in points)
    return f'<polygon points="{coords}" fill="{SHARED}"/>'


def panel(network, left, rows):
    x0, x1 = left + 112, left + 391

    def scale(value):
        return x0 + (x1 - x0) * log(value / 0.75) / log(3.3 / 0.75)

    yield label(left + 13, 122, network, size=18, weight=700)
    yield label(left + 13, 150, "Fleet", fill=MUTED)
    yield label(left + 53, 150, "Requests", fill=MUTED)
    for tick in (0.8, 1.0, 1.25, 1.5, 2.0, 3.0):
        x = round(scale(tick), 2)
        is_baseline = tick == 1.0
        yield line(x, 158, x, 420, stroke=MUTED if is_baseline else "#d9e1e8",
                   dash="4 3" if is_baseline else "none")
        yield label(x, 444, f"{tick:g}×", fill=MUTED, size=13, anchor="middle")

    for i, row in enumerate(rows):
        y = 171 + 29 * i
        if i in (3, 6):
            yield line(left + 13, y - 15, x1, y - 15)
        yield label(left + 19, y + 5, row["vehicles"])
        yield label(left + 58, y + 5, row["requests"])
        tuned = scale(float(row["scenario_tuned"]))
        shared = scale(float(row["shared_policy"]))
        # Small vertical offsets keep both points visible when costs coincide.
        yield line(tuned, y - 4, shared, y + 4, stroke="#8a98a5")
        yield circle(tuned, y - 4)
        yield diamond(shared, y + 4)


def main():
    with (ROOT / "data/gphh-costs.csv").open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))

    items = [
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {WIDTH} {HEIGHT}" '
        'role="img" aria-labelledby="title description">',
        '<title id="title">Electric fleet dispatch policy costs</title>',
        '<desc id="description">Mean cost relative to nearest-neighbor dispatch in 18 '
        'test configurations. The best shared policy beats the baseline in 12 '
        'configurations and is worse in six. The cost axis is logarithmic.</desc>',
        f'<rect width="{WIDTH}" height="{HEIGHT}" rx="12" fill="#ffffff" '
        'stroke="#d9e1e8"/>',
        '<g font-family="system-ui, sans-serif">',
        label(28, 40, "Electric fleet dispatch: policy costs", size=25, weight=700),
        label(28, 66, "Mean cost relative to nearest neighbor · lower is better",
              fill=MUTED, size=16),
        circle(34, 89),
        label(46, 94, "Tuned per configuration"),
        diamond(257, 89),
        label(269, 94, "Best shared policy"),
        line(438, 89, 461, 89, stroke=MUTED, dash="4 3"),
        label(470, 94, "Nearest-neighbor baseline"),
        line(440, 105, 440, 453),
    ]
    for network, left in (("Paderborn", 15), ("Höxter", 450)):
        items.extend(panel(network, left, [r for r in rows if r["road_network"] == network]))

    items.extend((label(440, 472, "Normalized cost (log scale)", fill=MUTED,
                        anchor="middle"), "</g>", "</svg>"))
    target = ROOT / "assets/gphh-costs.svg"
    target.parent.mkdir(exist_ok=True)
    target.write_text("\n".join(items) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
