execute unless score @s og_warriorguard matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Iron Guard first from the skill grid."}]}
execute if score @s og_warriorguard matches 1 run effect @s resistance 1 8 true
execute if score @s og_warriorguard matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Iron Guard!"}]}