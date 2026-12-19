execute unless score @s og_rogueedge matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Critical Edge first from the skill grid."}]}
execute if score @s og_rogueedge matches 1 run effect @s strength 1 6 true
execute if score @s og_rogueedge matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Critical Edge!"}]}