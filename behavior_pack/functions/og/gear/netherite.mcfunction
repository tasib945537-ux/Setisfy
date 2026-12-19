execute if score @s og_gear matches 2 if entity @s[hasitem={item=minecraft:netherite_ingot,quantity=4..}] if entity @s[hasitem={item=minecraft:diamond,quantity=8..}] run clear @s minecraft:netherite_ingot 0 4
execute if score @s og_gear matches 2 if entity @s[hasitem={item=minecraft:diamond,quantity=8..}] run clear @s minecraft:diamond 0 8
execute if score @s og_gear matches 2 run give @s minecraft:netherite_sword 1
execute if score @s og_gear matches 2 run give @s minecraft:netherite_helmet 1
execute if score @s og_gear matches 2 run give @s minecraft:netherite_chestplate 1
execute if score @s og_gear matches 2 run give @s minecraft:netherite_leggings 1
execute if score @s og_gear matches 2 run give @s minecraft:netherite_boots 1
execute if score @s og_gear matches 2 run scoreboard players set @s og_gear 3
execute if score @s og_gear matches 0..1 run tellraw @s {"rawtext":[{"text":"§cForge the Iron and Diamond sets first."}]}
execute if score @s og_gear matches 3.. run tellraw @s {"rawtext":[{"text":"§cYou already forged the Sovereign Set."}]}
