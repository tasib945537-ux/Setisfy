# OVERGEARED: WORLD OF SATISFY

Solo-friendly Minecraft Bedrock 1.21.x RPG starter source, designed to stay lightweight on lower-RAM Android phones.

## Current build — setup still required

The current source milestone is not yet command-free. Until the automatic bootstrap milestone is implemented and tested, setup still requires:
1. Import the Behavior Pack and Resource Pack.
2. Create a new Bedrock 1.21.x world and activate both packs.
3. Run:
   - `/function og/setup/install`
   - `/function og/setup/starter_village`
   - `/function og/setup/spawn_npcs`
   - `/function og/menu/main`

The profile installer preserves existing player stats if run again.

## Current player menu and progression

- `/function og/menu/main`
- `/function og/status`
- `/function og/menu/classes`
- `/function og/menu/quests`
- `/function og/menu/skills`
- `/function og/menu/regions`

Starter classes: Warrior, Archer, Mage, Rogue, Cleric. Higher rarities are intended to be earned through progression and discoveries, not freely selected from the starter menu.

## Current Guild and Party

This milestone has one shared world Adventurers Guild and one Party at a time.
- Guild: `og/guild/create`, `og/guild/invite`, `og/guild/accept`, `og/guild/leave`, `og/guild/status`, `og/guild/donate`
- Party: `og/team/create`, `og/team/invite`, `og/team/accept`, `og/team/leave`, `og/team/status`

These are lightweight scoreboard/tag systems. Shared inventory, party teleport, and automatic XP splitting are not implemented yet.

## Current NPCs and quests

The starter village setup spawns 22 named villagers. Their dialogue scripts are manually triggered in this build; name-addressed natural chat, autonomous NPC jobs, permanent death persistence, and full NPC memory are not implemented yet.

Current quest functions include:
- `og/quests/accept_main01`
- `og/quests/complete_main01`
- `og/quests/accept_field_supplies`
- `og/quests/complete_field_supplies`

Field Supplies requires 16 wheat. The reward function checks that requirement before consuming items and granting rewards.

## World design and next milestone

- [WORLD_BIBLE.md](WORLD_BIBLE.md) — Seven Realms, capitals, original campaign, classes, and lore.
- [AUTO_WORLD_RUNTIME.md](AUTO_WORLD_RUNTIME.md) — command-free first-load bootstrap, name-addressed NPC chat, local scripted NPC routines/tasks, persistent identity and permanent death, seeded random structures, and runtime test requirements.

The target experience is a ready-to-import `.mcworld`: open it and play, with no setup commands. This is a target, not a feature already shipped. The current build still requires the commands above.

## Honest limitations

The current source is a Behavior Pack and Resource Pack starter, not a fully realized anime-style RPG. Villagers use vanilla animations; generated kingdom terrain, autonomous NPC life simulation, natural NPC chat, permanent death tracking, custom anime character rigs, advanced boss behavior, and full automatic quest progression still need implementation and Bedrock 1.21.x runtime testing. A valid ZIP or `.mcworld` archive alone does not prove gameplay works.
