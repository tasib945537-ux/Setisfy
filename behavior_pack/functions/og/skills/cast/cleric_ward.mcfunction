execute unless score @s og_clericward matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Sacred Ward first from the skill grid."}]}
execute if score @s og_clericward matches 1 run effect @s resistance 1 10 true
execute if score @s og_clericward matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Sacred Ward!"}]}