execute unless score @s og_mageember matches 1 run tellraw @s {"rawtext":[{"text":"§cUnlock Ember Bolt first from the skill grid."}]}
execute if score @s og_mageember matches 1 run effect @s fire_resistance 1 8 true
execute if score @s og_mageember matches 1 run tellraw @s {"rawtext":[{"text":"§bSkill cast: Ember Bolt!"}]}