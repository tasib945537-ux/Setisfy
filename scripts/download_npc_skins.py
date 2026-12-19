#!/usr/bin/env python3
"""Fetch CC0-1.0 Minecraft skin PNGs for the SATISFY resource-pack asset library.

These are classic 64x64 player skins. They are included as source assets only;
they are NOT yet wired to the vanilla wandering-trader NPC renderer.
"""
from pathlib import Path
from urllib.request import Request, urlopen
from io import BytesIO
import json

from PIL import Image

ROOT = Path("resource_pack/textures/entity/npc_skins")
ROOT.mkdir(parents=True, exist_ok=True)

SKINS = [
    {
        "file": "green_wizard.png",
        "name": "Green Wizard",
        "slug": "yesil-buyucu",
        "page": "https://www.minecraftlibrary.com/en/skins/yesil-buyucu",
        "license": "CC0-1.0",
        "model": "classic",
    },
    {
        "file": "blue_elf.png",
        "name": "Blue Elf",
        "slug": "mavi-elf",
        "page": "https://www.minecraftlibrary.com/en/skins/mavi-elf",
        "license": "CC0-1.0",
        "model": "classic",
    },
    {
        "file": "purple_crest_villager.png",
        "name": "Purple Crest Villager",
        "slug": "mor-armali-koylu",
        "page": "https://www.minecraftlibrary.com/en/skins/mor-armali-koylu",
        "license": "CC0-1.0",
        "model": "classic",
    },
    {
        "file": "green_crest_blacksmith.png",
        "name": "Green Crest Blacksmith",
        "slug": "yesil-armali-demirci",
        "page": "https://www.minecraftlibrary.com/en/skins/yesil-armali-demirci",
        "license": "CC0-1.0",
        "model": "classic",
    },
]

for skin in SKINS:
    url = f"https://www.minecraftlibrary.com/en/skins/{skin['slug']}/download"
    request = Request(url, headers={"User-Agent": "OVERGEARED-SATISFY-build/1.0"})
    with urlopen(request, timeout=45) as response:
        data = response.read()
    image = Image.open(BytesIO(data)).convert("RGBA")
    if image.size != (64, 64):
        raise SystemExit(f"{skin['name']} expected 64x64 PNG, got {image.size}")
    target = ROOT / skin["file"]
    image.save(target, format="PNG")
    print(f"Downloaded and validated {target}")

(ROOT / "SOURCES.json").write_text(
    json.dumps(
        {
            "note": "CC0-1.0 classic 64x64 skins. Stored as source assets; not yet assigned to custom NPC render controllers.",
            "skins": SKINS,
        },
        indent=2,
    ) + "\n",
    encoding="utf-8",
)
