execute if score @s og_gear matches 1 if entity @s[hasitem={item=minecraft:diamond,quantity=12..}] if entity @s[hasitem={item=minecraft:leather,quantity=8..}] run function og/gear/diamond_do
execute if score @s og_gear matches 0 run tellraw @s {"rawtext":[{"text":"§cForge the Iron Vanguard Set first."}]}
execute if score @s og_gear matches 1 run tellraw @s {"rawtext":[{"text":"§cNeed 12 Diamonds and 8 Leather for the Astral Set."}]}
execute if score @s og_gear matches 2.. run tellraw @s {"rawtext":[{"text":"§cYou already forged this tier or a higher one."}]}