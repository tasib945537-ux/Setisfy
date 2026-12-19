execute unless score @s og_roguestep matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Shadow Step first from the skill grid."}]}
execute if score @s og_roguestep matches 1 run effect @s speed 2 5 true
execute if score @s og_roguestep matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Shadow Step!"}]}