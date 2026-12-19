execute unless score @s og_magemana matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Mana Flow first from the skill grid."}]}
execute if score @s og_magemana matches 1 run effect @s regeneration 1 5 true
execute if score @s og_magemana matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Mana Flow!"}]}