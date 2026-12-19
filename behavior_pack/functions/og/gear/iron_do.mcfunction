clear @s minecraft:iron_ingot 0 12
clear @s minecraft:leather 0 8
give @s minecraft:iron_sword 1
give @s minecraft:iron_helmet 1
give @s minecraft:iron_chestplate 1
give @s minecraft:iron_leggings 1
give @s minecraft:iron_boots 1
scoreboard players set @s og_gear 1
tellraw @s {"rawtext":[{"text":"§6FORGED: IRON VANGUARD SET! §7Your first adventurer gear is ready."}]}