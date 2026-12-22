"""Render the checked CSV as a standalone SVG, without plotting dependencies."""
import csv
from pathlib import Path


def render():
    path = Path(__file__).with_name("retention.csv")
    with path.open(encoding="ascii") as stream:
        rows = [tuple(map(int, row)) for row in list(csv.reader(stream))[1:]]
    rows = [row for row in rows if 12 <= row[0] <= 31]
    navy, grey, orange, teal = "#192e43", "#44596a", "#be501e", "#087875"
    out = ['<svg xmlns="http://www.w3.org/2000/svg" width="1020" height="500" '
           'viewBox="0 0 1020 500" role="img" aria-labelledby="title desc">',
           '<title id="title">One-step losses among least ancestors</title>',
           '<desc id="desc">Stacked bars by horizon from 12 to 31. At horizon 29, '
           '6.54 percent acquire a smaller competitor and none drop.</desc>',
           '<rect width="1020" height="500" fill="white"/>',
           '<g font-family="DejaVu Sans, Arial, sans-serif">']

    def text(x, y, label, size=15, color=grey, anchor="start", bold=False):
        weight = 700 if bold else 400
        out.append(f'<text x="{x}" y="{y}" fill="{color}" font-size="{size}" '
                   f'font-weight="{weight}" text-anchor="{anchor}">{label}</text>')

    def box(x, y, w, h, color):
        out.append(f'<rect x="{x}" y="{y:.2f}" width="{w}" height="{h:.2f}" fill="{color}"/>')

    text(32, 40, "Why least ancestors fail the next step", 25, navy, bold=True)
    text(32, 70, "Share of all least ancestors at horizon n, keeping the same launches below 2ⁿ", 17)
    box(33, 94, 16, 16, orange)
    text(58, 108, "Still above launch, now reached by a smaller start", 16, navy)
    box(554, 94, 16, 16, teal)
    text(579, 108, "At or below launch", 16, navy)
    baseline, unit = 403, 14
    for pct in range(0, 19, 3):
        y = baseline - pct * unit
        text(59, y + 5, f"{pct}%", 14, anchor="end")
        box(70, y, 925, 1, grey if pct == 0 else "#dbe4e9")
    for n, growth, least, next_growth, kept, caught in rows:
        x = 79 + (n - 12) * 46
        height = unit * 100 * (least - kept) / least
        lower = unit * 100 * caught / least
        out.append(f'<g><title>n = {n}, {caught} caught and {least-kept-caught} '
                   f'at or below launch out of {least}</title>')
        box(x, baseline - lower, 31, lower, orange)
        box(x, baseline - height, 31, height - lower, teal)
        text(x + 15.5, baseline - height - 8, f"{height/unit:.1f}", 13, navy, "middle")
        text(x + 15.5, 428, n, 15, navy, "middle", bold=True)
        if growth == next_growth:
            box(x + 4, 435, 23, 3, orange)
        out.append('</g>')
    text(32, 474, "Underlined horizons had no drops among any strict growth survivors. Labels show total loss in percent.", 15)
    out.extend(["</g>", "</svg>"])
    return "\n".join(out) + "\n"


if __name__ == "__main__":
    print(render(), end="")
