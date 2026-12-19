execute if score @s og_gear matches 0 if entity @s[hasitem={item=minecraft:iron_ingot,quantity=12..}] if entity @s[hasitem={item=minecraft:leather,quantity=8..}] run clear @s minecraft:iron_ingot 0 12
execute if score @s og_gear matches 0 if entity @s[hasitem={item=minecraft:leather,quantity=8..}] run clear @s minecraft:leather 0 8
execute if score @s og_gear matches 0 run give @s minecraft:iron_sword 1
execute if score @s og_gear matches 0 run give @s minecraft:iron_helmet 1
execute if score @s og_gear matches 0 run give @s minecraft:iron_chestplate 1
execute if score @s og_gear matches 0 run give @s minecraft:iron_leggings 1
execute if score @s og_gear matches 0 run give @s minecraft:iron_boots 1
execute if score @s og_gear matches 0 run scoreboard players set @s og_gear 1
execute if score @s og_gear matches 1.. run tellraw @s {"rawtext":[{"text":"§cYou already forged this tier. Gather materials for the next rank."}]}
