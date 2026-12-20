# SATISFY — Seven Realms Expansion Blueprint

Status: planning + source audit. This document is NOT proof that the structures or NPC autonomy are already implemented in a playable Bedrock world.

## Target world scale

- Seven themed realms, each with one capital and several villages/outposts.
- Target per realm: 40–50 distinct house plots (45 default), plus shops, inns, farms, civic buildings, roads, plazas, bridges, walls, gates, gardens and landmarks.
- Target total: about 315 house plots across seven realms. Use modular variation, not 315 identical copies.
- Generate one region at a time. Keep distant regions dormant and simulate them with lightweight counters.

## Realm visual identity

| Realm | Capital | Architecture and details |
|---|---|---|
| Valoria | Asterhold | Timber-and-stone homes, slate roofs, paved main road, guild square, castle walls, banners, gardens |
| Sahar | Qasr Zahra | Sandstone homes, shaded alleys, courtyards, oasis, bazaar awnings, cisterns |
| Nivaria | Frostheim | Spruce homes, snow roofs, warm windows, frozen canals, hot-spring shelters |
| Sylvandor | Lethariel | Tree-platform homes, curved bridges, canopy paths, gardens, lanterns |
| Khaz-Mor | Irondeep | Stone halls, mountain homes, bridges, lift platforms, forge district |
| Varkhul | Blackspire | Dark stone homes, ash gardens, fortified roads, sheltered courtyards |
| Drakoria | Wyrmrest | Cliffside homes, terraces, observatories, sky bridges, mountain gardens |

## Street-level detail checklist

Every settlement template should support:
- Main road, side lanes, footpaths, crossings and signposts.
- House numbers, doors, windows, roof variants, chimneys and interior furniture.
- Street lamps, benches, barrels, crates, carts, wells, fountains and flower boxes.
- Markets with stalls, awnings, counters and storage.
- Farms with crop rows, compost/storage sheds, irrigation and animal pens.
- Public spaces: inn, town hall/guild, school or academy, clinic/healer, workshop, library and notice board.
- Perimeter: fences, low walls, gates, watch platforms and bridges where terrain needs them.

## NPC builder simulation — required design

NPCs should act like autonomous builders, but within Bedrock's real API limits:
1. Each NPC receives a stable ID, home, role, faction, current task, inventory ledger, skill level and daily schedule.
2. A town planner reserves a vacant plot and selects a structure blueprint suitable for the realm.
3. A builder checks a simulated material list and gathers available resources through bounded local tasks.
4. Construction happens in small batches with a strict blocks-per-tick budget; never issue huge fill operations in one tick.
5. The NPC visibly visits the plot, works in stages, pauses for rest, and records completed stages.
6. A saved construction ledger prevents duplicate builds after reload.
7. Other roles contribute: farmers supply food, haulers move materials, shopkeepers trade, and town staff allocate plots.
8. If materials are missing or terrain is unsuitable, the task pauses safely and reports why.

Important implementation distinction:
- Bedrock Script API entities do not automatically gain player-level block placement, pathfinding, inventory, or unrestricted building just because they are named NPCs.
- A reliable first version should use authored block blueprints and a deterministic local task simulator. It can look like NPCs build structures, but it is not unrestricted human-like intelligence.
- Use native Bedrock blocks and textures for the actual world. FBX/OBJ/GLB assets cannot simply be dropped into a Bedrock world as block structures; they need conversion/rebuilding as block palettes or supported entity geometry.
- Do not claim autonomous construction works until tested in Bedrock 1.21.x, including save/reload.

## Performance rules for Walton H10-class devices

- Activate only the current settlement and nearby NPCs.
- Cap active NPCs and construction agents per loaded region.
- Use a small construction queue and process a few block operations per tick.
- Use compact 16x16 or 32x32 texture atlases where possible.
- Avoid scanning every entity every tick.
- Simulate distant towns in coarse time steps.
- Provide a world setting to reduce decorative details and active NPC counts.

## External asset sources checked (building/environment assets only)

These are candidate source libraries, not yet imported into the Bedrock packs. Re-check the exact upstream licence and file contents before downloading any individual asset.

- Kenney Fantasy Town Kit (CC0; 160 town pieces; source listing): https://kenney.nl/assets/fantasy-town-kit
- Quaternius Medieval Village MegaKit (CC0; 300+ modular village pieces; source listing): https://quaternius.com/packs/medievalvillagemegakit.html
- Quaternius Medieval Village Pack (CC0; about 45 village buildings/props): https://quaternius.com/packs/medievalvillage.html
- The Fool's Foundry Medieval Village free Hamlet Pack (CC0; modular houses, roads, bridge, fences, lamps and props): https://the-fools-foundry.itch.io/medieval-village
- DreamingwithRobots Low-Poly Medieval Village Starter Kit (CC0; modular building pieces): https://dreamingwithrobots.itch.io/low-poly-medieval-village-starter-kit
- ZaddyFi Voxel Town & Village Kit (144-model free CC0 subset; buildings, roads, harbour, gardens and interiors): https://zaddyfi.itch.io/town-village

## Import pipeline

1. Download only assets with an explicit compatible licence.
2. Keep original source files and licence text in an asset-source folder.
3. Convert suitable modular pieces into Bedrock block palettes / structure templates; do not bundle unsupported 3D files as if Bedrock can render them.
4. Generate realm-specific variants from shared templates and palettes.
5. Add source attribution/CC0 notes even where not required.
6. Run pack validation, then import into Bedrock 1.21.x and test on-device.

## Delivery gates

- [ ] 45 plot placements per realm are generated without overlap.
- [ ] Each realm has a recognizable capital district and at least two smaller settlements.
- [ ] NPC builder visibly performs staged construction and persists progress after save/reload.
- [ ] No NPC or structure spawns inside blocked terrain or outside the reserved region.
- [ ] Texture and geometry budgets are tested on a low-RAM Android device.
- [ ] A clean Bedrock import and in-world play test is recorded.

