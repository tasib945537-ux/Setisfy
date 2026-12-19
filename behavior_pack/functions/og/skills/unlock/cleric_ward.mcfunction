scoreboard players set @s og_skilltemp 0
execute if score @s og_class matches 5 if score @s og_level matches 5.. if score @s og_sp matches 1.. unless score @s og_clericward matches 1 run scoreboard players set @s og_skilltemp 1
execute if score @s og_skilltemp matches 1 run scoreboard players remove @s og_sp 1
execute if score @s og_skilltemp matches 1 run scoreboard players set @s og_clericward 1
execute if score @s og_skilltemp matches 1 run tellraw @s {"rawtext":[{"text":"§aSacred Ward unlocked! Cast: /function og/skills/cast/cleric_ward"}]}
execute if score @s og_clericward matches 1 unless score @s og_skilltemp matches 1 run tellraw @s {"rawtext":[{"text":"§eSacred Ward is already unlocked."}]}
execute unless score @s og_class matches 5 run tellraw @s {"rawtext":[{"text":"§cThis skill belongs to another class."}]}
execute if score @s og_class matches 5 if score @s og_level matches ..4 run tellraw @s {"rawtext":[{"text":"§cRequired level: 5."}]}
execute if score @s og_class matches 5 if score @s og_level matches 5.. if score @s og_sp matches ..0 unless score @s og_clericward matches 1 run tellraw @s {"rawtext":[{"text":"§cYou need 1 Skill Point."}]}