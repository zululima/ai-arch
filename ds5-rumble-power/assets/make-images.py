# SPDX-License-Identifier: AGPL-3.0-or-later
# Draws the repository's link card (1280x640) and README banner (1280x400) as SVG,
# then renders each to PNG with rsvg-convert: python3 make-images.py <folder>.
import math, subprocess, sys, pathlib

out = pathlib.Path(sys.argv[1])
FONT = "Noto Sans"
NAME = "ds5-rumble-power"
LINE = "Turn a DualSense's rumble down on Linux, for one game or all"


def wave(x, y, w, amp, cycles, color, width, opacity):
    pts = []
    for i in range(241):
        t = i / 240
        pts.append(f"{x + w * t:.1f},{y - amp * math.sin(t * cycles * 2 * math.pi):.1f}")
    return (f'<polyline points="{" ".join(pts)}" fill="none" stroke="{color}" stroke-width="{width}" '
            f'stroke-opacity="{opacity}" stroke-linejoin="round" stroke-linecap="round"/>')


def waves(x, y, w, amp, size):
    # The same buzz at full power, faint, and at half power, bright, with their labels.
    return "\n".join([
        wave(x, y, w, amp, 5, "#9cc4ff", size * 0.18, 0.35),
        wave(x, y, w, amp / 2, 5, "#3d8bff", size * 0.32, 1),
        f'<text x="{x + w + size * 0.8:.0f}" y="{y - amp + size * 0.35:.0f}" font-family="{FONT}" '
        f'font-size="{size:.0f}" fill="#9cc4ff" fill-opacity="0.7">100%</text>',
        f'<text x="{x + w + size * 0.8:.0f}" y="{y - amp / 2 + size * 0.35:.0f}" font-family="{FONT}" '
        f'font-weight="700" font-size="{size:.0f}" fill="#ffffff">50%</text>',
    ])


def card(w, h, title_size, sub_size, tx, ty, wv, lines):
    sub = "".join(
        f'<text x="{tx + 3}" y="{ty + sub_size * (1.7 + 1.45 * i):.0f}" font-family="{FONT}" '
        f'font-size="{sub_size}" fill="#c3d3ea">{l}</text>' for i, l in enumerate(lines))
    return f'''<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}">
<defs><linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
<stop offset="0" stop-color="#07101f"/><stop offset="0.6" stop-color="#0c1d3d"/><stop offset="1" stop-color="#123a73"/>
</linearGradient></defs>
<rect width="{w}" height="{h}" fill="url(#bg)"/>
{waves(*wv)}
<text x="{tx}" y="{ty}" font-family="{FONT}" font-weight="700" font-size="{title_size}" fill="#ffffff">{NAME}</text>
{sub}
</svg>
'''


def render(name, svg, scale):
    (out / f"{name}.svg").write_text(svg)
    subprocess.run(["rsvg-convert", "-z", str(scale), "-o", str(out / f"{name}.png"),
                    str(out / f"{name}.svg")], check=True)


render("social-preview", card(1280, 640, 84, 34, 80, 200,
       (80, 470, 960, 90, 30), ["Turn a DualSense's rumble down on Linux,", "for one game or all"]), 1)
render("readme-banner", card(1280, 400, 64, 26, 70, 130,
       (70, 300, 1000, 60, 24), [LINE]), 2)
