execute if score @s og_gear matches 2 if entity @s[hasitem={item=minecraft:netherite_ingot,quantity:4..}] if entity @s[hasitem={item=minecraft:diamond,quantity:8..}] run function og/gear/netherite_do
execute if score @s og_gear matches 0..1 run tellraw @s {"rawtext":[{"text":"§cForge the Iron and Diamond sets first."}]}
execute if score @s og_gear matches 2 run tellraw @s {"rawtext":[{"text":"§cNeed 4 Netherite Ingots and 8 Diamonds for the Sovereign Set."}]}
execute if score @s og_gear matches 3.. run tellraw @s {"rawtext":[{"text":"§cYou already forged the Sovereign Set."}]}