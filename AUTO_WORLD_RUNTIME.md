# Automatic World Runtime — implementation contract

This is the next engineering milestone for OVERGEARED: WORLD OF SATISFY. It is a specification, not a claim that the runtime already exists.

## Player experience: no setup commands

The deliverable must be a ready-to-open `.mcworld` with both packs already attached and the startup flow configured. On first world load, the pack must initialize player data, create the starter settlement, place the initial NPC cast, seed the world randomizer, and start the opening story. The player must not type setup/function commands. Chat is reserved for ordinary conversation with NPCs and other players.

The release gate is strict: import the generated `.mcworld` into the target Bedrock 1.21.x version, open it on a clean world, and verify initialization without typing commands. Do not claim this gate passed until a real Bedrock runtime test is recorded.

## NPC name-addressed chat

- Listen for normal player chat in the local Script API runtime.
- Parse a leading NPC name or exact alias, for example: `Rowan, where is the guild?`
- Resolve only a living, loaded NPC within a configured conversation radius. If multiple matches exist, ask the player to get closer or use a unique name.
- Cancel the message from public chat only when it is clearly addressed to an NPC; ordinary player chat remains normal.
- Reply as the named NPC, using their role, current schedule, faction, relationship score, memory flags, and current quest state.
- Keep a bounded per-player/per-NPC conversation memory in world dynamic properties. No web calls, cloud LLM, external AI, API key, or network dependency.
- Use authored dialogue templates plus deterministic context rules. It is a local game dialogue system, not unrestricted human-level intelligence.

## NPC life simulation

Each named NPC has a stable ID, display name, role, faction, home, workplace, daily schedule, needs, relationship values, memory flags, current goal, inventory abstraction, and life state.

State machine: HOME, WORK, TRAVEL, SOCIAL, REST, ALERT, QUEST, INJURED, DECEASED.

NPC task examples:
- Farmer tends a plot, harvests/records produce, and delivers supplies.
- Blacksmith works at the forge and makes equipment when materials are available.
- Merchant travels between market stalls and changes available stock from simulated supply.
- Guard patrols assigned points and responds to local alerts.
- Adventurer NPC accepts a contract, travels to its objective, records success/failure, and returns for a reward.
- Guild staff publish contracts based on settlement needs.
- Royal court NPCs hold roles, issue decrees/events, and react to faction reputation.

For performance on low-RAM phones, fully simulate only nearby/loaded NPCs. Advance distant NPC schedules in coarse time steps. Cap active agents, pathfinding attempts, dialogue history, and structure placement per tick.

## Persistent death and succession

Every important NPC has a permanent unique ID and a life-state record stored independently of the entity instance. On confirmed death, persist DECEASED before cleanup. Never respawn that same identity on reload. A replacement may inherit the office, shop, or title but must receive a new ID, name, relationships, and history. Add a save/reload test proving a deceased NPC stays deceased.

## Randomized world and structures

Randomness must be reproducible from a saved world seed. Use weighted templates and bounded placement attempts, not unbounded random block placement.

First playable region:
1. Valoria starter village with inn, blacksmith, market, farms, guild hall, guard post, player home, roads, and nearby ruins.
2. Asterhold capital district with royal castle, throne hall, noble quarter, academy, cathedral, market, city gate, barracks, and surrounding farms.
3. Crossroads trade settlement and a road network.

Then expand the Seven Realms:
- Valoria — Asterhold, human kingdom.
- Sahar — Qasr Zahra, desert kingdom.
- Nivaria — Frostheim, frozen kingdom.
- Sylvandor — Lethariel, elven forest realm.
- Khaz-Mor — Irondeep, dwarven mountain realm.
- Varkhul — Blackspire, demon frontier.
- Drakoria — Wyrmrest, dragon highlands.

Each realm needs a capital, multiple small settlements, roads/travel routes, faction NPCs, local resources, at least one dungeon entrance, and a regional story chain. Generate/activate regions in chunks; do not load all realms' NPCs at once.

## Story and progression

Original campaign: The Seven Seals. The player starts as a new adventurer. The realms disagree over the failing seals and the routes they protect. Quests, allies, guild standing, crafting discoveries, and NPC survival should change which story branches and endings are available.

Keep starter classes Warrior, Archer, Mage, Rogue, and Cleric. Advanced classes and rarities are earned from mentors, discoveries, trials, crafting, and reputation. A legendary crafting path should be discoverable rather than selectable at the start.

## Required engineering deliverables

1. Behavior Pack + Resource Pack with compatible manifests and Script API module versions.
2. First-load bootstrap with no player command input.
3. Local chat-to-NPC resolver and authored dialogue engine.
4. NPC identity/state persistence, routines, task simulation, and permanent-death ledger.
5. Seeded structure templates and bounded region generator.
6. Ready-to-import `.mcworld` with packs pre-attached.
7. Automated static validation plus actual Bedrock 1.21.x import, first-load, chat, NPC task, save/reload, and low-RAM tests.

A source commit, successful ZIP build, or valid `.mcworld` archive alone does not prove gameplay works. Mark each feature implemented only after its corresponding runtime test passes.
