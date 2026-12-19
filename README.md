# OVERGEARED: WORLD OF SATISFY

Solo-friendly Minecraft Bedrock 1.21.x RPG starter source.

## Install
1. Download the repository ZIP.
2. Zip the CONTENTS of `behavior_pack` into a .mcpack and import it.
3. Zip the CONTENTS of `resource_pack` into a second .mcpack and import it.
4. Create a NEW Bedrock 1.21.x world, activate both packs, enable cheats.
5. Run these commands in order:
   - `/function og/setup/install`
   - `/function og/setup/starter_village`
   - `/function og/setup/spawn_npcs`
   - `/function og/menu/main`

## NPC dialogue
Use `/function og/npc/guide`, `blacksmith`, `merchant`, `innkeeper`, `archivist`, `guard`, `farmer`, or `quest_board`.

## Regions
Use `/function og/regions/valoria`, `desert`, `frozen`, `forest`, `dwarven`, `demon`, or `dragon` for region briefings.

## Quest
- `/function og/quests/accept_main01`
- `/function og/quests/complete_main01`
- `/function og/quests/accept_field_supplies`
- `/function og/quests/complete_field_supplies`

## Animation note
The seven spawned villagers use Minecraft's built-in villager movement, idle and profession/work animations. This lightweight milestone does not yet include custom anime-style rigs or bespoke animation controllers. Vanilla entities keep performance suitable for lower-RAM phones.

## Honest limitations
This repository currently contains Behavior Pack and Resource Pack source, not a ready-to-import .mcworld. A real .mcworld requires a valid Bedrock LevelDB world save. NPC dialogue is manually triggered through functions; custom proximity dialogue UI, generated kingdom terrain, advanced boss AI, dungeons and fully automatic quest progression remain future work. Test commands in a new world before using an existing save.
