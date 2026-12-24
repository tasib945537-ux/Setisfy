# OVERGEARED: WORLD OF SATISFY

Solo-friendly Minecraft Bedrock 26.x RPG world source, designed to stay lightweight on lower-RAM Android phones.

## Latest runtime milestone (in progress)

The Behavior Pack now includes a Script API entry point:
- First player join attempts to initialize profile data, build the starter village and a bounded randomized Valoria district (guild hall, inn, smithy, roads, farm plots and varied houses), spawn the initial NPC cast and open the RPG menu automatically.
- A kingdom/capital-labelled sidebar is created as `VALORIA | ASTERHOLD`; a visible kingdom name marker is placed beside the district.
- The district randomizer is bounded and lightweight, but its exact layout has not yet been runtime-tested on Android.
- Nearby named villagers can receive name-addressed chat messages; the player's normal chat is not cancelled.
- NPC replies are local rule/template responses, not an external AI service.
- A lightweight named-NPC death ledger is started.

Important: the Bedrock chat-send event is documented as pre-release. The chat listener is guarded so the pack can still load if that event is unavailable, but name-addressed NPC chat must be verified in the target Bedrock 26.x runtime. The script and world have not yet been tested inside the Android game.

## What still needs work

- The old mcfunction dialogue system remains available.
- NPC responses are limited scripted templates, not open-ended AI or true long-term personal memory.
- NPC daily work schedules, autonomous task completion, faction politics, royal court simulation, successors, and reliable permanent-death persistence are not complete.
- A saved-seed, fully reproducible world generator and the seven fully built capitals are not complete; the current starter district uses a bounded random layout.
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


## Original pixel-art textures (latest source update)

The Resource Pack now contains original 32x32 item icons for Ember Edge, Frostfang, Dragon Slayer, Seal Shard, Guild Medal, Warden Core, Dragon Scale and Mire Heart. The item atlas maps each custom item identifier to its own texture file. Four original 64x64 boss skin textures are also included for Seal Guardian, Frost Warden, Ash Drake and Mire Behemoth, and their client-entity definitions point to those files.

These are first-pass pixel-art skins. Boss geometry is still based on the current humanoid/zombie-style client geometry rather than bespoke animated dragon/behemoth models. Only the Seal Guardian currently has a dedicated animation file. No Minecraft client runtime test or world build has been run for this update.

## Source review notes

- The repository currently contains 200 tracked files across behavior/resource packs, scripts, functions, docs and workflows.
- All checked behavior entity, item, loot-table, recipe and animation JSON files parsed successfully during source review.
- The Script API chat listener remains dependent on the pre-release chat-send event and needs an in-game check on the target Bedrock version.
- Level/XP progression is not yet a complete automatic loop; some quests award XP, but an automatic XP threshold/level-up and Skill Point award system still needs implementation.
- Class skill nodes currently provide basic status-effect casts, not custom projectile attacks, cooldown UI or bespoke combat animations.


## Bedrock 26.x migration status

The `minecraft-26x-upgrade` branch targets the stable Bedrock 26.x line. The world build workflow defaults to BDS 1.26.71.1 and supports a manually selected 1.26.x stable server build. The world manifests now declare a 1.26.0 minimum engine version.

Compatibility is not yet runtime-certified: the behavior pack still declares the legacy stable `@minecraft/server` 1.17.0 dependency and its Script API calls need a 26.x validation/port pass. The GitHub Actions build must pass, then the generated .mcworld must be imported and tested in the actual Bedrock 26.x Android client before calling this release playable. Keep the main branch and previous world backups intact until that test passes.
