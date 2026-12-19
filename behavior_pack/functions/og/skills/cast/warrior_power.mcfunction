execute unless score @s og_warriorpower matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Power Strike first from the skill grid."}]}
execute if score @s og_warriorpower matches 1 run effect @s strength 1 5 true
execute if score @s og_warriorpower matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Power Strike!"}]}