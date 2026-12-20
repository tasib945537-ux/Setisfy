# SATISFY World Content Expansion — Castles, Creatures, Bosses & Skins

This is the content build plan for the seven-realm Bedrock world. It is not a claim that every listed structure or skin is already present in a playable world.

## World scale target

- Seven realms, each with one capital, two satellite settlements, one frontier outpost, one dungeon/ruin, and one boss arena.
- 40–50 distinct home plots per realm (target 45; 315 total). Use 8–12 house shells per realm with roof, wall, window, and furnishing variants so streets do not look copied.
- Each capital: outer wall, four gates, keep/castle, throne room, noble quarter, guild hall, market, inn, archive/library, academy or temple, healer, workshop, guard hall, farms, water supply, gardens, and connected roads.
- Each settlement: homes, market stalls, well, farm plots, storage, work building, notice board, lanterns, paths, fences, and small details.
- Generate one region at a time. Keep distant realms inactive to protect low-RAM phones.

## Capital and castle identities

| Realm | Capital | Castle and town style |
|---|---|---|
| Valoria | Asterhold | High stone curtain wall, four towers, central keep, royal hall, paved market streets, timber homes |
| Sahar | Qasr Zahra | Sandstone citadel, shaded courtyards, oasis gardens, covered bazaar, cistern and rooftop paths |
| Nivaria | Frostheim | Snow-capped keep, spruce halls, ice-channel bridges, warm-lit houses and hot-spring quarter |
| Sylvandor | Lethariel | Canopy palace, living-tree towers, curved bridges, elevated homes, hanging gardens |
| Khaz-Mor | Irondeep | Mountain gate, deep stone hall, forge quarter, lift platforms, carved halls and bridge spans |
| Varkhul | Blackspire | Dark basalt fortress, layered walls, ash gardens, sheltered lanes and watchtowers |
| Drakoria | Wyrmrest | Cliffside citadel, terrace homes, high bridges, observatory, mountain gardens |

## Creature and boss roster

Use non-graphic fantasy encounters with clear telegraphs, retreat routes, and safe spawn boundaries. Do not spawn boss encounters near the starter village or player homes.

| Realm | Common creatures | Named boss encounter |
|---|---|---|
| Valoria | forest slime, cave bat, moss golem | The Old Seal Guardian |
| Sahar | dune crawler, oasis wisp, sandstone sentinel | The Sunken Pharaoh |
| Nivaria | frostling, snow hare, ice wisp | The Frost Warden |
| Sylvandor | thorn sprite, glade slime, ancient treant | The Hollow Grove Keeper |
| Khaz-Mor | crystal mite, deep-cave bat, stone golem | The Irondeep Colossus |
| Varkhul | ember sprite, ash crawler, basalt guardian | The Ashen Regent |
| Drakoria | cliff drake, cloud wisp, mountain golem | The Ash Drake |

Existing entity definitions already include Ash Drake, Frost Warden, Mire Behemoth, and Seal Guardian. Their JSON, client entity definitions, textures, spawn rules, and runtime behavior must be checked together before treating them as complete.

## NPC and skin requirements

- Keep named NPC identities stable; give each a role, home, workplace, daily routine, and a distinct outfit palette.
- Include both male-presenting and female-presenting character options across every realm; do not assign all female skins to one role or realm.
- Add at least 2 male-presenting and 2 female-presenting 64x64 classic skins per realm as an initial asset target, plus 2–3 role variants (guard, merchant, farmer, scholar, healer, craftsperson).
- Only download skins with a clear reuse license (CC0, public domain, or explicit redistribution permission). Record original page, creator, license, and file hash in a source manifest.
- A skin PNG in the resource pack is only an asset. It is not automatically applied to a wandering trader. Custom NPC geometry, material, render controller, animation, and entity client definitions are required for actual in-world use.
- Add a player skin selection screen only after the skin assets and Bedrock player-skin workflow are verified.

## Modular asset import

Preferred sources to evaluate (check current license and file terms before each import):
- Kenney Fantasy Town Kit: https://kenney.nl/assets/fantasy-town-kit
- Quaternius Medieval Village MegaKit: https://quaternius.com/packs/medievalvillagemegakit.html
- Quaternius Medieval Village Pack: https://quaternius.com/packs/medievalvillage.html
- The Fool's Foundry Medieval Village: https://the-fools-foundry.itch.io/medieval-village

FBX, OBJ, and GLB assets are not Bedrock structures. Convert suitable meshes into low-poly block palettes or Bedrock geometry, then test collision, texture size, and mobile rendering. Keep decorative props small and reuse textures.

## Build and test gates

1. Validate every entity JSON and resource-pack client entity reference.
2. Confirm every downloaded asset's license and record its source/hash.
3. Build and import the packs into Bedrock 1.21.x.
4. Verify one sample house, one castle section, one creature, one boss, and one male/female NPC skin in-world.
5. Verify save/reload, spawn limits, and low-RAM performance before scaling up.
6. Do not label the 315-home target complete until all realm plots are actually generated and checked in-game.

## Performance limits

- Nearby NPCs only: active routines and pathfinding.
- Distant NPCs: coarse schedule counters, not live entities.
- Bosses: one encounter active per loaded dungeon region; never auto-spawn a full roster.
- Build structures in small batches and stop safely if the target area is obstructed.
- Keep textures at 64x64 or 128x128 where possible; avoid oversized texture atlases.
