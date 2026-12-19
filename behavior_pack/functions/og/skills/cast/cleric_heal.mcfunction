execute unless score @s og_clericheal matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Healing Light first from the skill grid."}]}
execute if score @s og_clericheal matches 1 run effect @s regeneration 1 8 true
execute if score @s og_clericheal matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Healing Light!"}]}