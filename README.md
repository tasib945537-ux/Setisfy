# OVERGEARED: WORLD OF SATISFY

Solo-friendly Minecraft Bedrock 1.21.x RPG starter source, designed to stay lightweight on lower-RAM Android phones.

## Latest runtime milestone (in progress)

The Behavior Pack now includes a Script API entry point:
- First player join attempts to run profile setup, starter-village setup, NPC spawning and the opening menu automatically.
- Nearby named villagers can receive name-addressed chat messages; the player's normal chat is not cancelled.
- NPC replies are local rule/template responses, not an external AI service.
- A lightweight named-NPC death ledger is started.

Important: the Bedrock chat-send event is documented as pre-release. The chat listener is guarded so the pack can still load if that event is unavailable, but name-addressed NPC chat must be verified in the target Bedrock 1.21.x runtime. The script and world have not yet been tested inside the Android game.

## What still needs work

- The old mcfunction dialogue system remains available.
- NPC responses are limited scripted templates, not open-ended AI or true long-term personal memory.
- NPC daily work schedules, autonomous task completion, faction politics, royal court simulation, successors, and reliable permanent-death persistence are not complete.
- Seeded random town/kingdom generation and the seven fully built capitals are not complete.
- The current world build workflow packages a world with packs attached, but a fresh build is still required after these runtime changes.

## Existing progression

Starter classes: Warrior, Archer, Mage, Rogue, Cleric. Higher class paths and rarity tiers are intended to be earned through progression and discoveries.

Existing quest functions include:
- og/quests/accept_main01
- og/quests/complete_main01
- og/quests/accept_field_supplies
- og/quests/complete_field_supplies

Field Supplies requires 16 wheat and checks the requirement before consuming items and granting rewards.

## Guild and Party

This milestone has one shared world Adventurers Guild and one Party at a time. These are lightweight scoreboard/tag systems. Shared inventory, party teleport, and automatic XP splitting are not implemented yet.

## World design

- [WORLD_BIBLE.md](WORLD_BIBLE.md) — Seven Realms, capitals, original campaign, classes, and lore.
- [AUTO_WORLD_RUNTIME.md](AUTO_WORLD_RUNTIME.md) — target design for automatic startup, local NPC chat, low-RAM routines, identity/death, seeded structures, and test requirements.

The intended deliverable is a ready-to-import .mcworld that opens without player setup commands. This remains in progress; do not treat the current source archive or previous world artifact as the finished automatic world.
