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

The profile installer preserves existing player stats if run again.

## Player menu
- `/function og/menu/main`
- `/function og/status`
- `/function og/menu/classes`
- `/function og/menu/quests`
- `/function og/menu/skills`
- `/function og/menu/regions`

## Starter classes
Choose one:
- `/function og/classes/warrior`
- `/function og/classes/archer`
- `/function og/classes/mage`
- `/function og/classes/rogue`
- `/function og/classes/cleric`

Higher rarities are intended to be earned through progression and discoveries, not freely selected from the starter menu.

## Guild and Party team
This milestone has one shared world Adventurers Guild and one Party at a time.
- Create the first Guild / join the existing Guild: `/function og/guild/create`
- Invite the nearest player within 8 blocks: `/function og/guild/invite`
- Accept a Guild invitation: `/function og/guild/accept`
- Leave the Guild: `/function og/guild/leave`
- View Guild rank and shared bank: `/function og/guild/status`
- Donate 10 Gold to the shared Guild Bank: `/function og/guild/donate`
- Create a Party: `/function og/team/create`
- Party leader invites nearest player: `/function og/team/invite`
- Accept a Party invitation: `/function og/team/accept`
- Leave the Party (leader leaving disbands it): `/function og/team/leave`
- View online Party size: `/function og/team/status`

Guild rank 3 = Founder; rank 1 = Member. Party membership is a tag-based group; it does not yet provide shared inventory, party teleport, or automatic XP splitting. Use multiplayer testing before relying on it.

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

## World expansion design
See [`WORLD_BIBLE.md`](WORLD_BIBLE.md) for the anime-inspired Seven Realms setting, capital/settlement structure plan, main story arcs, class paths, and the design for persistent NPC identities, schedules, relationships, memories, quests, and permanent death. These are design specifications; they are not all implemented in the current Bedrock build yet.

## Honest limitations
This repository contains Behavior Pack and Resource Pack source, not a ready-to-import `.mcworld`. Villagers use vanilla animations; dialogue is manually triggered, and custom anime rigs, generated kingdom terrain, advanced boss AI, dungeons and fully automatic quest progression are not implemented yet. The Party/Guild features are lightweight scoreboard/tag systems and need Bedrock multiplayer runtime testing.
