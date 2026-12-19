execute unless score @s og_archershot matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Quick Shot first from the skill grid."}]}
execute if score @s og_archershot matches 1 run effect @s speed 1 6 true
execute if score @s og_archershot matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Quick Shot!"}]}