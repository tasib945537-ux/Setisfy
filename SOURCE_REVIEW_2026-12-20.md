# SATISFY full-source review — 20 Dec 2026

## Repository inventory
The current main branch contains the Behavior Pack, Resource Pack, Script API
runtime, function-based RPG systems, item definitions, recipes, loot tables,
four boss entity definitions/textures, build workflows, and world design docs.
The tree was inspected recursively; key runtime, manifest, atlas, item, setup,
NPC, quest, and workflow files were read.

## Confirmed working structure (source-level only)
- BP and RP manifests use format_version 2 and declare a Bedrock 1.21.0 minimum.
- BP declares @minecraft/server 1.17.0.
- The item atlas maps the eight pre-existing custom item identifiers to PNG files.
- Existing JSON files are parsed by the build workflow before packaging.
- Startup is triggered from playerSpawn initialSpawn and guarded by a scoreboard marker.
- The initial district builder creates a small bounded cluster around the first player.
- The source defines 22 named NPC identities and role-specific scripted greetings.
- The project contains five starter class paths, jobs, guild/party scoreboards,
  quests, regions, boss loot tables and a collection of function menus.

## Important gaps and risks
1. The 22 named NPCs are still minecraft:wandering_trader entities. Their
   appearances are vanilla trader skins; the downloaded player-skin PNGs are
   not automatically applied to them. Real custom human NPCs need a complete
   Bedrock custom entity/client-entity/geometry/render-controller/animation setup.
2. Most NPC replies are short templates. There is no generative conversation,
   durable relationship memory, autonomous job simulation, or complete daily schedule.
3. The name-addressed chat path uses the pre-release chatSend event and needs
   testing in the exact Bedrock 1.21.x Android runtime.
4. Random NPC placement can overlap or fail on obstructed terrain; the current
   script reports a failed spawn but does not retry a safe nearby location.
5. The initial village uses the first player's current coordinates. It is not
   yet a reproducible seed-based world generator.
6. Seven realm capitals are described in WORLD_BIBLE.md but are not fully built.
7. XP/level/skill-point progression is incomplete; several skills are status-effect
   commands rather than a full combat/animation system.
8. The workflow can package a fresh world, but successful packaging does not
   prove that every Script API event, NPC interaction, texture, or structure
   behaves correctly in Android Bedrock. A real device import/play test remains required.
9. The NPC skin downloader adds source PNG assets to the resource pack; it does
   not bind those textures to the current trader entity renderer.
10. The added economy/treasure icons are CC0 source textures and atlas entries.
    They are inventory visuals; they do not create a complete shop/economy loop.

## Low-RAM guidance
Keep the active settlement compact, cap nearby NPC counts, avoid per-tick scans
of all entities, and simulate distant realms only when the player approaches.
Use small texture files and load only the nearby region's structures.

## Validation status
Source inspection only. The current code has not been launched inside Minecraft
Bedrock on the target Android phone during this review. Treat runtime compatibility
and gameplay behavior as unverified until the world is imported and tested.
