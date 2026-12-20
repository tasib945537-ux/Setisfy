# OVERGEARED repository audit — 2026-12-21

## Canonical source
`tasib945537-ux/Setisfy` is the more complete Bedrock source repository. `tasib945537-ux/Minecraft-server` currently contains a small starter scaffold and project documentation; it is not a second complete implementation.

## Verified source contents in Setisfy
- Behavior Pack and Resource Pack with manifests.
- Script API entry point `behavior_pack/scripts/main.js`.
- RPG functions for five starter classes, skills, jobs, ranks, guild, party, quests, regions and NPC dialogue.
- Four custom boss entity definitions, boss summon functions and loot tables.
- Four boss client entity definitions and small texture files; only Seal Guardian has a dedicated animation file.
- Build workflows for add-on packs and a generated Bedrock Dedicated Server world.
- Source validation script checks JSON syntax, script entry, entity texture references and local function references.

## Runtime behavior found in code
- First player spawn attempts to run setup functions, create a compact starter district and spawn 22 named villagers.
- Local role/template NPC chat replies are implemented as a guarded `world.afterEvents.chatSend` listener.
- Seven realm outpost construction is queued in batches of four commands per tick.
- Realm outposts include compact wall/castle shells, roads, markets, farms and house shells.
- A simple builder villager places a tiny fixed lantern-stand blueprint; this is not general autonomous construction.
- Named villager deaths are written to a scoreboard ledger, but the code does not prevent the same identity from being respawned by every spawn path or implement full successor logic.

## Known limitations / release blockers
- README explicitly says the source has not been tested inside Bedrock on Android.
- `chatSend` is pre-release / version-sensitive and is guarded; name-addressed NPC chat needs target-version runtime testing.
- The first district seed uses `Date.now()`, so layouts are not reproducible from the saved world seed.
- Structures are command-built shells placed at the player's current Y level; they do not inspect terrain or avoid water, cliffs, caves, existing builds, or world height limits.
- The seven outposts are compact shells, not seven complete furnished capitals with multiple villages and roads connecting them.
- NPCs are vanilla villagers with local scripted responses, not unrestricted AI, deep persistent memory, autonomous quest completion or real independent professions.
- The death ledger records a death score but does not fully persist each NPC's identity, relationships, successor, and no-respawn rule.
- Boss definitions and assets exist, but full custom geometry/animation, combat testing, drops and balance are not proven by static validation.
- Successful pack workflow runs only prove static pack build/validation; they do not prove the `.mcworld` first-load or gameplay release gate.

## Required completion sequence
1. Run and inspect both GitHub Actions workflows; fix build-world packaging and publish a real `.mcworld` artifact.
2. Make world generation deterministic from the world seed and terrain-aware, with safe height/chunk/command bounds.
3. Replace repeated spawn assumptions with persistent NPC records, schedule/task state, and verified permanent-death/succession logic.
4. Add a bounded quest state machine linking the eight story arcs to regions, NPCs, boss objectives and rewards.
5. Verify every boss entity/client asset pair and test combat, drops and reload persistence.
6. Import the exact artifact into the user's Bedrock Android version and test first launch, pack activation, all realms, NPC interaction, bosses, save/reload and low-RAM performance.

## Truthful status
Setisfy is the canonical and substantially more developed source. It is still a prototype, not a fully completed seven-kingdom RPG world. No final tested world artifact is claimed by this audit.