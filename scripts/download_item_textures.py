#!/usr/bin/env python3
"""Fetch selected CC0 non-combat inventory textures for SATISFY.

Source files are from Tiddybub/2d-assets, whose repository LICENSE declares
CC0-1.0. This script intentionally downloads only economy, key, food and
treasure props; it does not import combat-item artwork.
"""
from pathlib import Path
from urllib.request import Request, urlopen
from urllib.parse import quote
from io import BytesIO
from PIL import Image

ROOT = Path("resource_pack/textures/items")
BASE = "https://raw.githubusercontent.com/Tiddybub/2d-assets/main/"
ASSETS = {
    "satisfy_gold_coin.png": "characters/new-platformer-pack/Sprites/Tiles/Default/coin_gold.png",
    "satisfy_silver_coin.png": "characters/new-platformer-pack/Sprites/Tiles/Default/coin_silver.png",
    "satisfy_bronze_coin.png": "characters/new-platformer-pack/Sprites/Tiles/Default/coin_bronze.png",
    "satisfy_gem_blue.png": "characters/new-platformer-pack/Sprites/Tiles/Default/gem_blue.png",
    "satisfy_gem_green.png": "characters/new-platformer-pack/Sprites/Tiles/Default/gem_green.png",
    "satisfy_gem_red.png": "characters/new-platformer-pack/Sprites/Tiles/Default/gem_red.png",
    "satisfy_key_blue.png": "characters/new-platformer-pack/Sprites/Tiles/Default/key_blue.png",
    "satisfy_apple.png": "characters/voxel-pack/PNG/Items/apple.png",
    "satisfy_bread.png": "nature/oga-white-bread/bread.png",
    "satisfy_treasure_chest.png": "fantasy/scribble-dungeons/PNG/Default%20(64px)/chest.png",
}

ROOT.mkdir(parents=True, exist_ok=True)
for filename, source in ASSETS.items():
    url = BASE + quote(source, safe="/%")
    req = Request(url, headers={"User-Agent": "SATISFY-CC0-asset-builder/1.0"})
    with urlopen(req, timeout=40) as response:
        raw = response.read()
    image = Image.open(BytesIO(raw)).convert("RGBA")
    if image.width < 8 or image.height < 8 or image.width > 512 or image.height > 512:
        raise SystemExit(f"Unexpected dimensions for {filename}: {image.size}")
    image.save(ROOT / filename, format="PNG", optimize=True)
    print(f"Added {filename}: {image.width}x{image.height}")
