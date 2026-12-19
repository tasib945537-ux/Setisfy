execute unless score @s og_archerfocus matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Eagle Focus first from the skill grid."}]}
execute if score @s og_archerfocus matches 1 run effect @s night_vision 1 20 true
execute if score @s og_archerfocus matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Eagle Focus!"}]}