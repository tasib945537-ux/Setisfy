# OVERGEARED: WORLD OF SATISFY — Standalone Game

## Product decision
This is a standalone 3D anime-inspired open-world RPG, NOT a Minecraft world, Bedrock add-on, or Minecraft server. Build a separate game project. Keep the existing Minecraft Setisfy branch and files untouched.

## Recommended technology
- Engine: Godot 4.x (open-source, no engine subscription fee).
- Primary target: Android; desktop builds are useful for development and testing.
- Rendering: scalable 3D pipeline with low/medium/high presets, baked lighting where practical, limited real-time shadows, LODs, occlusion and pooled effects.
- Gameplay architecture: data-driven resources for items, skills, NPC profiles, quests, enemies, loot and regions.
- Offline-first: no mandatory account, API key, paid service or always-on server.

## Game vision
A third-person fantasy anime RPG in a seamless-feeling open world made from streamed regions. The player explores, joins guilds, learns magic, crafts and enchants equipment, discovers dungeons, fights bosses and influences kingdoms. NPCs have their own schedules, goals, factions and relationships; the world continues through lightweight simulation when the player is away.

## Core systems
1. Third-person movement, camera, interaction, inventory and save/load.
2. Combat foundation: melee, ranged and elemental magic, stamina/mana, cooldowns, hit feedback and enemy telegraphs.
3. Character progression: XP, levels, five starter classes (Warrior, Archer, Mage, Rogue, Cleric), class evolutions, skill trees and awakening quests.
4. Equipment: weapons, armor, rarity tiers, crafting, enchantments, item compatibility and loot tables.
5. Living NPCs: stable identity, daily schedule, job, home, faction, relationships, goals and small persistent memory flags.
6. NPC simulation: detailed AI near the player; abstract time-step simulation for distant settlements to protect mobile performance.
7. World: seven distinct realms, towns, villages, roads, wilderness, ruins, dungeons, hidden treasures and regional bosses.
8. Society: guild ranks, contracts, trading, reputation, kingdom diplomacy, faction conflict and world events.
9. Quest framework: branching objectives, prerequisites, outcomes, rewards and persistent quest state.
10. Accessibility/performance: touch controls, remappable controls, subtitles, scalable UI, low-effects mode and graphics presets.

## Important realism constraints
- NPCs can behave autonomously through schedules, utility scoring and finite-state/goal systems; do not claim human-level general intelligence.
- Offline NPC dialogue is authored and context-aware. Optional online generative dialogue is out of scope for the free/offline baseline.
- A huge world is built incrementally with reusable procedural tools and hand-authored landmarks, not generated all at once.
- Use original or clearly licensed assets only. Record attribution and licence for each external asset.
- No paid assets, ripped commercial-game assets, or unclear redistribution rights.

## Development milestones
### M0 — Project foundation
Create a clean Godot project, Android/desktop export configuration, input map, scene structure, data conventions, automated checks and a playable greybox test scene.
### M1 — Playable vertical slice
Third-person movement, camera, one small original test region, one friendly NPC, one enemy, basic melee/magic, health/mana, inventory, save/load and touch controls.
### M2 — RPG progression
XP/levels, classes, skills, cooldowns, equipment, rarity, crafting and enchantment.
### M3 — Living NPC prototype
Several persistent NPCs with schedules, jobs, navigation, conversations, relationships and save/reload behaviour. Add distant coarse simulation.
### M4 — Content pipeline
Reusable tools for region assembly, buildings, vegetation, loot, quests, dungeons and boss encounters. Add realms gradually.
### M5 — Mobile optimization and release
Profile on low-memory Android hardware, reduce draw calls and active agents, test thermal/battery behaviour, fix crashes, then create signed release builds and publish installation instructions.

## First vertical-slice acceptance criteria
- Opens as a standalone app without Minecraft.
- Player can move, look, interact and use touch controls.
- A small test map can be explored in third person.
- At least one NPC follows a schedule and can be spoken to.
- At least one enemy can be fought using a basic attack and one magic skill.
- XP and a skill unlock persist after closing and reopening.
- Save data survives app restart.
- Low graphics mode is usable on the target Android phone.

## Current status
This document records the agreed direction and scope. It is not a completed game or APK. Do not label milestones complete until the project files build and the acceptance criteria are tested.