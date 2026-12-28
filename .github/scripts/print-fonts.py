#!/usr/bin/env python3
"""Build the static faces Typst needs from the same families as the site."""
from io import BytesIO
from pathlib import Path
from urllib.request import urlopen
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont

target = Path.home() / ".local/share/fonts/osg"
target.mkdir(parents=True, exist_ok=True)
for family in ("Lora", "Montserrat"):
    for italic in (False, True):
        base = family + ("-Italic" if italic else "")
        url = f"https://raw.githubusercontent.com/google/fonts/main/ofl/{family.lower()}/{base}%5Bwght%5D.ttf"
        with urlopen(url, timeout=40) as response:
            variable = TTFont(BytesIO(response.read()))
        for weight in (400, 600, 700):
            static = instantiateVariableFont(variable, {"wght": weight}, updateFontNames=True)
            static.save(target / f"{base}-{weight}.ttf")
