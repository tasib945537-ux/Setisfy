# SATISFY Asset & Repository Audit — December 2026

## Repository audit snapshot

The source tree contains a sizeable Behavior Pack function library, custom item definitions, four custom boss entity definitions, client-entity definitions, original pixel-art textures, NPC skin source tooling, Script API runtime code, and GitHub Actions workflows.

The README marks key gaps: no Android Bedrock runtime test; NPC routines and autonomous construction are incomplete; seven complete capitals are not generated; the starter layout is not fully deterministic; custom entity geometry is still placeholder-style; NPC skin PNGs are not yet bound to custom NPC renderers; and static packaging does not prove gameplay.

## Additional safe asset sources to evaluate

Use these sources for architecture, scenery, interiors, vegetation, decorative objects, and environment dressing. Re-check the live license and download terms before each import.

| Source | Useful content | Conversion note | Source |
|---|---|---|---|
| Kenney Fantasy Town Kit | Modular fantasy buildings and town props | Convert meshes into Bedrock geometry or block palettes | https://kenney.nl/assets/fantasy-town-kit |
| Kenney Castle Kit | Castle walls, towers, gates and keep pieces | Not directly a Bedrock structure file | https://kenney.nl/assets/castle-kit |
| Kenney Mini Dungeon | Dungeon rooms and environment pieces | Convert and optimize for mobile | https://kenney.nl/assets/mini-dungeon |
| Quaternius Medieval Village Pack | 44 medieval buildings and props; publisher page marks CC0 | FBX/OBJ/Blend need conversion | https://quaternius.com/packs/medievalvillage.html |
| Quaternius Medieval Village MegaKit | 300+ modular environment pieces; publisher page marks CC0 | FBX/OBJ/Blend/glTF need conversion | https://quaternius.com/packs/medievalvillagemegakit.html |
| Quaternius Fantasy Props MegaKit | Furniture, books, food, chests, market and interior props; publisher page marks CC0 | Import decorative/non-combat props only | https://quaternius.com/packs/fantasypropsmegakit.html |
| Microsoft Bedrock Creator Docs | Custom entity/client entity, geometry, texture and render-controller format | Technical reference | https://learn.microsoft.com/en-us/minecraft/creator/reference/content/entityreference/examples/cliententitydocumentation/cliententitydocumentationintroduction |

Publisher pages describe Quaternius Medieval Village Pack as CC0 and provide FBX/OBJ/Blend files; the MegaKit page describes 300+ modular pieces, CC0, and FBX/OBJ/Blend/glTF. Those are source models, not Bedrock-ready structure files. See https://quaternius.com/packs/medievalvillage.html and https://quaternius.com/packs/medievalvillagemegakit.html.

## Import rules

1. Do not copy a 3D pack into a Bedrock pack and assume it will render. Convert FBX, OBJ, glTF and Blend into Bedrock geometry or block structures.
2. Prefer native Minecraft blocks for the 315-home target. Use mesh assets only for a few low-poly landmark props after mobile testing.
3. Keep source archives outside the runtime pack; commit only converted assets that are actually used.
4. Store source, creator, license, source URL, download date, SHA-256, dimensions, and conversion target for every imported binary.
5. Do not include an asset unless its redistribution rights are explicit. CC0 sources are preferred.
6. A skin PNG alone does not change a wandering trader. A custom entity/client-entity definition, geometry, texture mapping, render controller and animation setup must agree.
7. Include male-presenting and female-presenting outfit variants across all realms. Verify actual PNG dimensions and license before use.

## World additions worth implementing next

- Asterhold: inner/outer walls, four gates, corner towers, central keep, throne room, courtyard, guild square, archive, academy, healer, market lanes and farms.
- Each regional town: 6–10 house variants, market, inn, well, workshop, notice board, garden, storage yard, paths and lanterns.
- Roads: kingdom road, trade road, forest path, mountain pass, desert caravan route, bridge and signpost sets.
- Interiors: beds, tables, shelves, books, barrels, baskets, food displays, rugs, banners, lamps and windows.
- World ecology: regional trees, flowers, mushrooms, rocks, ponds, streams, shore details and weather shelters.
- NPC roles: farmer, cook, merchant, archivist, healer, builder, courier, fisher, stable keeper, scholar and town steward. Use bounded simulations when unloaded.
- Exploration: signposted ruins, small caves, puzzle rooms, treasure rooms, scenic viewpoints, hidden gardens and travel shelters.
- Boss areas: one themed arena per realm, warning signs, safe spectator boundary, exit route, and one active encounter at a time. Keep encounters away from homes and spawn points.

## Build quality gates

- Validate JSON syntax and file references in CI.
- Verify behavior entity identifiers have matching resource client entities.
- Verify referenced textures, geometry, animation and render-controller files exist.
- Verify every downloaded binary has source/license/hash metadata.
- Build .mcpack and .mcworld artifacts.
- Import on target Bedrock 1.21.x Android; test clean first-load, NPC chat, NPC routines, save/reload, and performance.
- Keep a known-good release artifact and do not overwrite it with a failed build.

## Not claimed complete

This audit does not claim new castles, 315 houses, a custom NPC skin renderer, imported 3D packs, or autonomous builders are already present in a playable world. It adds a source-level quality gate and a verifiable asset roadmap.
