# OVERGEARED: WORLD OF SATISFY — World Bible

This document defines the next world-expansion milestone. It is design/lore content, not a claim that every mechanic is already implemented in Bedrock.

## Core direction

A solo-friendly anime-inspired fantasy MMORPG world. The player is one adventurer among many. Named NPCs have persistent identities and world consequences. No external or real-world AI service is used; behavior must be deterministic, local, lightweight game logic.

## NPC identity and life simulation

Every important NPC should have:
- Stable identity: unique ID, name, role, home, faction, and profession.
- Daily routine: work, travel, rest, social time, and emergency response.
- Needs: food, safety, rest, supplies, and a reason to travel.
- Relationships: trust, friendship, rivalry, family, guild membership, and reputation toward the player.
- Memory flags: quests completed together, gifts, help, broken promises, witnessed events, and faction changes.
- Personal goals: earn money, craft equipment, explore, protect a settlement, train, or complete a personal quest.
- Quest capability: NPCs can offer, accept, contribute to, and complete scripted tasks when the required world conditions are met.

### Permanent death rules

Named story NPCs are persistent world characters. If one dies, their identity is marked deceased and their personal quest chain/future dialogue changes. They must not silently respawn as the same person. A successor may inherit a job or title, but must have a different identity and story. No automatic revival.

Bedrock command-only packs cannot reliably detect every entity death or create full autonomous navigation. Permanent-death tracking therefore needs a tested entity lifecycle implementation (preferably a lightweight local Script API system or explicit death-state workflow), not just dialogue functions. Do not claim this feature is live until tested in Minecraft.

## NPC behavior states

Use a small deterministic state machine to keep mobile performance reasonable:
1. HOME
2. WORK
3. TRAVEL
4. SOCIAL
5. REST
6. ALERT
7. QUEST
8. INJURED
9. DECEASED

Only nearby/loaded NPCs should receive frequent updates. Distant settlements should use coarse time simulation rather than ticking every NPC constantly.

## Kingdoms and regions

The world map is planned as seven major realms plus neutral frontier settlements.

### 1. Valoria — Human Kingdom
- Capital: Asterhold
- Structures: royal castle, adventurers' guild, market square, academy, cathedral, city walls, farms, watchtowers, village roads.
- Story role: starting kingdom and political hub.
- Factions: Crown Guard, Adventurers' Guild, Merchant League.

### 2. Sahar — Desert Kingdom
- Capital: Qasr Zahra
- Structures: sandstone palace, oasis town, bazaar, caravanserai, buried temple, water cisterns.
- Story role: caravan mysteries, ancient ruins, water-right disputes.

### 3. Nivaria — Frozen Kingdom
- Capital: Frostheim
- Structures: ice citadel, timber villages, mines, hot-spring refuge, frozen shrine, beacon towers.
- Story role: lost expedition, winter supplies, ancient guardian.

### 4. Sylvandor — Elven Forest Realm
- Capital: Lethariel
- Structures: giant-tree city, canopy bridges, moonwell, ranger camps, living gates, hidden libraries.
- Story role: forest corruption, missing scouts, old treaties.

### 5. Khaz-Mor — Dwarven Mountain Realm
- Capital: Irondeep
- Structures: mountain gate, forge halls, mine network, lift shafts, underground lake, royal vault.
- Story role: forge competition, mining disaster, sealed-depth expedition.

### 6. Varkhul — Demon Frontier
- Capital: Blackspire
- Structures: obsidian fortress, ash villages, ruined temples, cursed roads, defensive outposts.
- Story role: dangerous border politics and the truth behind the demon war. Not every resident is automatically hostile.

### 7. Drakoria — Dragon Highlands
- Capital: Wyrmrest
- Structures: cliff monasteries, dragon-roosts, sky bridges, ancient observatory, volcanic sanctum.
- Story role: dragon pacts, lost eggs, ancient history, endgame trials.

### Neutral frontier
- Crossroads: a multi-faction trading town.
- Forgotten Watch: abandoned fort and early dungeon entrance.
- Lakehaven: fishing village and boat landing.
- The Guild Outpost: quest staging area between kingdoms.

## Main story — The Seven Seals

A network of seven ancient seals protects the routes between the realms. The seals are failing, causing monsters to migrate and old ruins to awaken. The player begins as a new adventurer in Valoria and gradually discovers that the kingdoms disagree about who should control the seals.

Story arcs:
1. A New Adventurer — learn the guild, choose a starter class, help the frontier village.
2. Roads Under Threat — escort supplies and investigate monster activity.
3. The Broken Treaty — travel to Sahar and Sylvandor; uncover conflicting histories.
4. The Deep Forge — help Khaz-Mor and recover a lost seal fragment.
5. Winter Without Dawn — investigate Nivaria's frozen shrine.
6. The Ashen Border — negotiate or fight through Varkhul's frontier conflict.
7. The Dragon Oath — reach Drakoria and learn the origin of the seals.
8. The Satisfy Chronicle — choose how the realms cooperate; endings depend on reputation, allies, and completed quest chains.

## Classes and progression

Starter classes remain Warrior, Archer, Mage, Rogue, and Cleric. Advanced paths are earned through mentors, trials, reputation, and discoveries:
- Warrior → Knight / Berserker / Guardian
- Archer → Ranger / Sniper / Beast Hunter
- Mage → Elementalist / Enchanter / Spellblade
- Rogue → Assassin / Shadow Dancer / Trickster
- Cleric → Priest / Paladin / Oracle

Rarity ladder: Common, Uncommon, Rare, Epic, Unique, Legendary, Mythic. Rarity is progression-gated; it must not be a free menu selection.

## Structure generation order

Build and test in small chunks for low-RAM Android:
1. Valoria starter village and guild square.
2. Asterhold capital district.
3. Crossroads trading town and roads.
4. One themed outpost for each realm.
5. One small dungeon per realm.
6. Realm capitals and endgame structures.

Use modular builds, restrained entity counts, and reusable palette-based structures. Avoid loading every realm at once.

## Implementation truth checklist

A feature is not considered implemented until it has:
- Actual Bedrock files and correct manifest/module versions.
- A repeatable install path.
- A successful import into Bedrock 1.21.x.
- Runtime testing on a real world.
- A test for save/reload persistence and multiplayer side effects where relevant.

Do not describe planned routines, NPC memory, autonomous quests, permanent death, generated capitals, or dungeons as completed until those tests pass.
