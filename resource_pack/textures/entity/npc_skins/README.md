# SATISFY NPC skin source assets

The build downloads four classic 64x64 Minecraft skins from Minecraft Library.
Each selected skin's detail page identifies its license as **CC0-1.0**.

Included assets:
- Green Wizard
- Blue Elf
- Purple Crest Villager
- Green Crest Blacksmith

Source and license details are recorded in `resource_pack/textures/entity/npc_skins/SOURCES.json`.

**Important:** These are player-skin UV textures. The current SATISFY NPCs are
vanilla wandering traders, so these files are included in the resource pack as
source assets but are not automatically rendered on those NPCs. A custom
humanoid entity/client-entity/geometry/animation pipeline is still required
before the NPCs visibly wear these skins. No female-design skin is included
because a matching CC0 source was not verified in this pass.
