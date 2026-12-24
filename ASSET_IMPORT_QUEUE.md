# OVERGEARED — External Asset Import Queue

Updated: 2026-12-21
Target: Minecraft Bedrock 26.x (BDS 1.26.71.1 build baseline); low-RAM Android (Walton H10 class).

This is a source and conversion queue, not a claim that these assets are already inside a playable world. Only import assets after checking the downloaded archive, exact licence, source hash, and Bedrock conversion result.

## Approved source candidates (CC0)

| Source | Published content | Intended use | Bedrock readiness |
|---|---|---|---|
| Quaternius Medieval Village MegaKit — https://quaternius.com/packs/medievalvillagemegakit.html | 300+ modular environment pieces; CC0; FBX/OBJ/Blend/glTF | Realm house modules, walls, roofs, doors, windows, floors, stairs | Not Bedrock-ready; convert selected pieces into block palettes / structure templates |
| Quaternius Medieval Village Pack — https://quaternius.com/packs/medievalvillage.html | 44 medieval buildings/props; CC0; FBX/OBJ/Blend | Landmark reference and selected village structures | Not Bedrock-ready; convert and mobile-optimize |
| Kenney Fantasy Town Kit — https://kenney.nl/assets/fantasy-town-kit | Fantasy town assets; CC0 source listing | Town props and building references | Verify downloaded formats; convert before use |
| Kenney Hexagon Kit — https://kenney-assets.itch.io/hexagon-kit | 70+ fantasy tiles/models; CC0 1.0; OBJ/FBX/glTF | Landscape, paths, rivers, village/city layout references | Convert tile concepts to Bedrock block palettes |
| The Fool's Foundry Medieval Village Hamlet Pack — https://the-fools-foundry.itch.io/medieval-village | Free modular medieval village source; CC0 per publisher listing | Houses, roads, bridge, fences, lamps, props | Verify archive and convert before use |
| DreamingwithRobots Low-Poly Medieval Village Starter Kit — https://dreamingwithrobots.itch.io/low-poly-medieval-village-starter-kit | Low-poly modular medieval village; CC0 per publisher listing | Optional landmark/reference assets | Verify archive and convert before use |

## Bedrock add-ons reviewed but not cleared for bundling

- Forgotten Kingdoms: Medieval Structures — supports Bedrock 1.21.132, but its page says All Rights Reserved. Do not copy into the combined world without creator permission. Standalone page: https://www.curseforge.com/minecraft-bedrock/addons/forgotten-kingdoms-medieval-structures-el-sando/files/8612814
- Medieval Structures / Feudal Furniture — supports Bedrock 1.21.132 in listed releases, but the project page says All Rights Reserved. Do not redistribute or merge without permission. Standalone page: https://www.curseforge.com/minecraft-bedrock/addons/medieval-structures

## Conversion and quality gates

1. Download only the CC0 source archives from their official publisher pages.
2. Record source URL, creator, stated licence, download date, archive SHA-256, and selected file paths.
3. Extract only peaceful architecture, furniture, landscaping, and decoration assets.
4. Convert 3D source pieces into Bedrock-supported geometry or authored block palettes. FBX/OBJ/glTF files cannot be dropped into a Bedrock world as structures.
5. Prefer block palettes for the 315-house goal; reserve custom meshes for a small number of low-poly landmarks.
6. Keep each realm's palette visually distinct: Valoria stone/timber; Sahar sandstone/courtyards; Nivaria spruce/snow; Sylvandor canopy/wood; Khaz-Mor mountain stone; Varkhul dark stone/ash gardens; Drakoria cliffside/terraces.
7. Enforce mobile budgets: low texture count, bounded geometry, nearby-only decorative entities, no background scanning of unloaded regions.
8. Run JSON/reference validation, package .mcpack/.mcworld, then test import, save/reload, and performance in the target Bedrock Android version.

## Excluded from this import queue

- All Rights Reserved packs without explicit written permission for redistribution/derivative bundling.
- Packs whose core gameplay is combat-oriented.
- Assets with unclear provenance, missing licence, broken download, or unsupported format that cannot be converted and tested.

## Current verified state

The repository already contains an asset audit and seven-realm expansion blueprint. This file records a tighter import queue. No external 3D archive is claimed downloaded, converted, or included yet; no Bedrock in-game test is claimed.


## 26.x compatibility gate

The source assets listed above remain candidate sources, not imported Bedrock add-ons. Re-check each project's current release, explicit redistribution licence, and 26.x compatibility before inclusion. A 1.21.x label is not proof of 26.x support. Do not merge binary packs into the world until their manifests, Script API dependencies, entity schemas, textures, and runtime behavior have been validated on Bedrock 26.x.
