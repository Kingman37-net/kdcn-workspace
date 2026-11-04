#!/usr/bin/env python3

from PIL import Image
import subprocess
import os
import xml.etree.ElementTree as ET
from xml.sax.saxutils import escape

BASE = os.path.dirname(os.path.abspath(__file__))

INPUT = os.path.join(BASE, "logo.png")
TEMP = os.path.join(BASE, "temp", "colour-masks")
OUTPUT = os.path.join(BASE, "output", "BODMAS-CHAMAA.svg")

COLORS = [
    "#010409",
    "#019EFB",
    "#FBB102",
    "#FCFCFC",
    "#1B4D35",
    "#22C312",
    "#0567A1",
    "#956E0C",
    "#BBB506",
    "#9FA1A7",
    "#2D82AA",
]

SVG_NS = "http://www.w3.org/2000/svg"

def run():
    if not os.path.isfile(INPUT):
        raise FileNotFoundError(INPUT)

    os.makedirs(TEMP, exist_ok=True)
    os.makedirs(os.path.dirname(OUTPUT), exist_ok=True)

    image = Image.open(INPUT).convert("RGBA")
    width, height = image.size
    pixels = image.load()

    svg_layers = []

    for index, color in enumerate(COLORS):
        rgb = tuple(
            int(color[i:i+2], 16)
            for i in (1, 3, 5)
        )

        mask = Image.new("1", (width, height), 0)
        mask_pixels = mask.load()

        for y in range(height):
            for x in range(width):
                r, g, b, a = pixels[x, y]

                if a < 32:
                    continue

                distance = sum(
                    (pixel - target) ** 2
                    for pixel, target in zip((r, g, b), rgb)
                )

                if distance < 1800:
                    mask_pixels[x, y] = 1

        mask_path = os.path.join(TEMP, f"colour-{index}.pbm")
        svg_path = os.path.join(TEMP, f"colour-{index}.svg")

        mask.save(mask_path)

        subprocess.run(
            [
                "potrace", mask_path,
                "-s", "-o", svg_path,
                "--turdsize", "2",
                "--alphamax", "1",
                "--opttolerance", "0.2",
            ],
            check=True
        )

        tree = ET.parse(svg_path)
        root = tree.getroot()

        group = root.find(f"{{{SVG_NS}}}g")

        if group is None:
            raise RuntimeError(f"Missing Potrace group: {svg_path}")

        transform = group.get("transform")

        if not transform:
            raise RuntimeError(f"Missing transform: {svg_path}")

        paths = group.findall(f"{{{SVG_NS}}}path")

        layer_paths = []

        for path in paths:
            data = path.get("d")

            if data:
                layer_paths.append(
                    f'<path fill="{color}" d="{escape(data)}"/>'
                )

        svg_layers.append(
            f'<g transform="{escape(transform)}">'
            + "".join(layer_paths)
            + '</g>'
        )

        print(f"[OK] Processed {color}")

    svg = f'''<?xml version="1.0" encoding="UTF-8"?>
<svg xmlns="{SVG_NS}"
     width="{width}"
     height="{height}"
     viewBox="0 0 {width} {height}">
<title>BODMAS CHAMAA</title>
<desc>Count Well, Live Better.</desc>
{''.join(svg_layers)}
</svg>
'''

    with open(OUTPUT, "w", encoding="utf-8") as f:
        f.write(svg)

    print("\nSVG conversion completed!")
    print(f"Output: {OUTPUT}")

if __name__ == "__main__":
    run()
