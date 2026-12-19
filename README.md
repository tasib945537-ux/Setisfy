# OVERGEARED: WORLD OF SATISFY

Solo-friendly Minecraft Bedrock 1.21.x RPG starter source, designed to stay lightweight on lower-RAM Android phones.

## Install
1. Download the repository ZIP.
2. Zip the CONTENTS of `behavior_pack` into a `.mcpack` and import it.
3. Zip the CONTENTS of `resource_pack` into a second `.mcpack` and import it.
4. Create a NEW Bedrock 1.21.x world, activate both packs, enable cheats.
5. Run these commands in order:
   - `/function og/setup/install`
   - `/function og/setup/starter_village`
   - `/function og/setup/spawn_npcs`
   - `/function og/menu/main`

## Main menu
- `/function og/menu/main`
- `/function og/status`
- `/function og/menu/classes`
- `/function og/menu/quests`

## Starter classes
Choose one:
- `/function og/classes/warrior`
- `/function og/classes/archer`
- `/function og/classes/mage`
- `/function og/classes/rogue`
- `/function og/classes/cleric`

Higher rarities (Rare, Epic, Unique, Legendary and Mythic) are intended to be earned through progression, discoveries and major challenges, not freely selected from the starter menu.

## NPC dialogue
The village setup spawns 22 named villagers. Talk scripts are manually triggered with:
- Core: `/function og/npc/guide`, `blacksmith`, `merchant`, `innkeeper`, `archivist`, `guard`, `farmer`, `quest_board`
- Additional: `healer`, `ranger`, `elf_scout`, `dwarf`, `desert_guide`, `ice_warden`, `rogue`, `mage`, `beast_tamer`, `enchanter`, `guild_master`, `royal_envoy`, `fisher`, `cook`, `treasure_hunter`

## Regions
Use `/function og/regions/valoria`, `desert`, `frozen`, `forest`, `dwarven`, `demon`, or `dragon` for region briefings.

## Quests
- `/function og/quests/accept_main01`
- `/function og/quests/complete_main01`
- `/function og/quests/accept_field_supplies`
- `/function og/quests/complete_field_supplies`

Field Supplies requires 16 wheat. The reward function checks that requirement before consuming items and granting rewards.

## Animation and performance
Villagers, animals and the golem use Minecraft's built-in movement, idle and profession animations. Vanilla entities keep this milestone lightweight for lower-RAM phones.

## Honest limitations
This repository contains Behavior Pack and Resource Pack source, not a ready-to-import `.mcworld`. A real `.mcworld` requires a valid Bedrock LevelDB world save. NPC dialogue is manually triggered through functions; click-to-talk UI, custom anime-style rigs, bespoke animation controllers, generated kingdom terrain, advanced boss AI, dungeons and fully automatic quest progression are not implemented yet. Test in a new world before using an existing save.
