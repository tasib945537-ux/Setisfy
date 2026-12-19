scoreboard players set @s og_skilltemp 0
execute if score @s og_class matches 2 if score @s og_level matches 5.. if score @s og_sp matches 1.. unless score @s og_archerfocus matches 1 run scoreboard players set @s og_skilltemp 1
execute if score @s og_skilltemp matches 1 run scoreboard players remove @s og_sp 1
execute if score @s og_skilltemp matches 1 run scoreboard players set @s og_archerfocus 1
execute if score @s og_skilltemp matches 1 run tellraw @s {"rawtext":[{"text":"§aEagle Focus unlocked! Cast: /function og/skills/cast/archer_focus"}]}
execute if score @s og_archerfocus matches 1 unless score @s og_skilltemp matches 1 run tellraw @s {"rawtext":[{"text":"§eEagle Focus is already unlocked."}]}
execute unless score @s og_class matches 2 run tellraw @s {"rawtext":[{"text":"§cThis skill belongs to another class."}]}
execute if score @s og_class matches 2 if score @s og_level matches ..4 run tellraw @s {"rawtext":[{"text":"§cRequired level: 5."}]}
execute if score @s og_class matches 2 if score @s og_level matches 5.. if score @s og_sp matches ..0 unless score @s og_archerfocus matches 1 run tellraw @s {"rawtext":[{"text":"§cYou need 1 Skill Point."}]}