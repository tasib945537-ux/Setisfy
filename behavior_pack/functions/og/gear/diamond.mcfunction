execute if score @s og_gear matches 1 if entity @s[hasitem={item=minecraft:diamond,quantity=12..}] if entity @s[hasitem={item=minecraft:leather,quantity=8..}] run clear @s minecraft:diamond 0 12
execute if score @s og_gear matches 1 if entity @s[hasitem={item=minecraft:leather,quantity=8..}] run clear @s minecraft:leather 0 8
execute if score @s og_gear matches 1 run give @s minecraft:diamond_sword 1
execute if score @s og_gear matches 1 run give @s minecraft:diamond_helmet 1
execute if score @s og_gear matches 1 run give @s minecraft:diamond_chestplate 1
execute if score @s og_gear matches 1 run give @s minecraft:diamond_leggings 1
execute if score @s og_gear matches 1 run give @s minecraft:diamond_boots 1
execute if score @s og_gear matches 1 run scoreboard players set @s og_gear 2
execute if score @s og_gear matches 0 run tellraw @s {"rawtext":[{"text":"§cForge the Iron Vanguard Set first."}]}
execute if score @s og_gear matches 2.. run tellraw @s {"rawtext":[{"text":"§cYou already forged this tier or a higher one."}]}
