# Anime RPG Expansion Plan

Project: OVERGEARED: WORLD OF SATISFY
Target: Minecraft Bedrock 1.21.x on Android first; desktop Bedrock compatibility where possible.
Preserve the existing Setisfy world and packs. Work on this isolated feature branch; keep additions bounded and testable.

## Product direction
A persistent anime-inspired fantasy sandbox RPG. The player is one adventurer in a living world. The first release remains a Bedrock world/add-on, not a claim of a standalone native 3D game.

## Core pillars
1. Living NPCs: stable identities, names, jobs, schedules, homes, factions, relationships, personal goals and bounded memories.
2. Autonomous settlement: farmers tend/record crops, merchants manage stock, smiths craft from supplies, guards patrol, and guild adventurers take contracts and return with outcomes.
3. World consequences: persistent death ledger, new-identity successors, faction reputation, supply changes, dynamic events and branching quests.
4. Anime progression: five starter classes, advanced evolutions, skill trees, skill points, cooldowns, mana/stamina, elemental affinities and awakening trials.
5. Magic and gear: fire, water, ice, wind, earth, lightning, light and shadow; enchantments, crafting, loot tiers and boss materials.
6. Seven realms: Valoria/Asterhold, Sahar/Qasr Zahra, Nivaria/Frostheim, Sylvandor/Lethariel, Khaz-Mor/Irondeep, Varkhul/Blackspire and Drakoria/Wyrmrest.
7. Exploration: ruins, dungeons, hidden rooms, treasure, world events, regional bosses, guild contracts, escort routes and lore.
8. Mobile-first: no always-on cloud AI or API keys; cap nearby active NPCs, throttle pathfinding/block edits, coarse-simulate distant NPCs and offer reduced effects.

## NPC behaviour contract
Use deterministic states: HOME, WORK, TRAVEL, SOCIAL, REST, ALERT, QUEST, INJURED, DECEASED. Each NPC has a stable ID and compact saved record. Only nearby NPCs receive frequent updates. Use bounded movement goals and recover from blocked routes.
NPC chat is contextual authored dialogue, not unrestricted human-level AI. It considers role, location, task, relationship, faction, memory flags and quest state. Ordinary player chat remains unaffected unless clearly addressed to a nearby named NPC.

## Progression contract
- Starter classes: Warrior, Archer, Mage, Rogue, Cleric.
- Advanced paths unlock through mentors, quests, trials and discoveries.
- Rarity path: Common, Uncommon, Rare, Epic, Unique, Legendary, Mythic.
- Skills require thresholds, points, prerequisites, mana/cooldown costs and feedback.
- Enchantments need item compatibility, costs, tiers and discoverable recipes.
- Bosses reward materials, lore and progression unlocks.

## Implementation sequence
### Phase 0 — Baseline
- Audit manifests, Script API versions, scripts, entity identifiers, functions and pack references.
- Keep main untouched; validate JSON, JavaScript syntax, references and archive structure.
- Record untested features honestly.
### Phase 1 — Reliable starter
- Make first-load bootstrap idempotent and safe after interruption.
- Fix menu/function references; initialize a clean world without manual commands.
- Make settlement placement terrain-aware and strictly bounded.
- Add repeatable .mcworld build/import checks.
### Phase 2 — NPC life simulation
- Persistent identity records, schedules and small job behaviours.
- Local name-addressed dialogue, relationship/memory flags.
- Death persistence and successor logic only after save/reload tests.
### Phase 3 — RPG progression
- Automatic XP thresholds, level-ups and skill points.
- Class selection, advanced unlocks, prerequisites and cooldowns.
- Elemental magic, mana costs, enchantment recipes and compatible gear.
- Loot tables and boss reward progression.
### Phase 4 — World content
- Expand one region at a time with reusable structures and documented licences.
- Add dungeons, regional quest chains, faction events and bosses.
- Review every external add-on for licence, Bedrock version, dependencies, identifier collisions, scripts and performance before inclusion.
### Phase 5 — Release verification
- Import into target Bedrock 1.21.x; verify startup, NPC jobs/chat, progression, combat, save/reload and death persistence.
- Test on a low-RAM Android device with active-entity and tick budgets.
- Publish a ready-to-import world only after these checks.

## Acceptance tests
- Fresh world opens with both packs attached and no setup command.
- Reopening does not duplicate the starter settlement or NPC cast.
- NPC task state persists across reload.
- A deceased NPC does not return with the same identity.
- NPC chat is proximity-limited and ordinary player chat still works.
- XP, level-up, skill points, mana and cooldowns work repeatably.
- Realm generation cannot exceed its configured area or command budget.
- Reduced effects and coarse distant simulation preserve playability.

## Asset policy
Prefer original assets and assets with explicit reusable licences such as CC0 or compatible permissive licences. Keep attribution beside every imported asset. Do not redistribute paid, ripped or unclear-licence assets.

## Current truth
This file is a development plan, not proof that listed features are implemented. The existing README and runtime notes remain the source of truth until each acceptance test passes.