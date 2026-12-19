execute unless score @s og_class matches 1 run tellraw @s {"rawtext":[{"text":"§cThis skill belongs to another class."}]}
execute if score @s og_class matches 1 if score @s og_level matches ..0 run tellraw @s {"rawtext":[{"text":"§cRequired level: 1."}]}
execute if score @s og_class matches 1 if score @s og_level matches 1.. if score @s og_sp matches ..0 run tellraw @s {"rawtext":[{"text":"§cYou need 1 Skill Point."}]}
execute if score @s og_class matches 1 if score @s og_level matches 1.. if score @s og_sp matches 1.. unless score @s og_warriorpower matches 1 run scoreboard players remove @s og_sp 1
execute if score @s og_class matches 1 if score @s og_level matches 1.. if score @s og_sp matches 0.. unless score @s og_warriorpower matches 1 run scoreboard players set @s og_warriorpower 1
execute if score @s og_warriorpower matches 1 run tellraw @s {"rawtext":[{"text":"§aPower Strike unlocked! Cast: /function og/skills/cast/warrior_power"}]}