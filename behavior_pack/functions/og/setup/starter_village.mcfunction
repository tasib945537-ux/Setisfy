fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 grass_block
fill ~-3 ~-1 ~-3 ~3 ~-1 ~3 oak_planks
fill ~-3 ~ ~-3 ~3 ~2 ~-3 oak_planks
fill ~-3 ~ ~3 ~3 ~2 ~3 oak_planks
fill ~-3 ~ ~-3 ~-3 ~2 ~3 oak_planks
fill ~3 ~ ~-3 ~3 ~2 ~3 oak_planks
fill ~-2 ~3 ~-2 ~2 ~3 ~2 oak_planks
setblock ~ ~ ~-3 air
setblock ~ ~1 ~-3 air
setblock ~-2 ~1 ~-4 torch
setblock ~2 ~1 ~-4 torch
summon villager ~1 ~ ~1
summon villager ~-1 ~ ~1
summon villager ~0 ~ ~2
summon iron_golem ~0 ~ ~-5
summon cat ~4 ~ ~3
summon wolf ~-4 ~ ~3
summon chicken ~4 ~ ~-4
summon cow ~-4 ~ ~-4
tellraw @s {"rawtext":[{"text":"§aStarter village created. Villagers and animals use built-in Minecraft walking, idle and interaction animations."}]}
