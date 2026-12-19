scoreboard objectives add og_level dummy Level
scoreboard objectives add og_xp dummy XP
scoreboard objectives add og_gold dummy Gold
scoreboard objectives add og_sp dummy SkillPoints
scoreboard objectives add og_class dummy Class
scoreboard objectives add og_quest dummy Quest
scoreboard objectives add og_rep dummy Reputation
scoreboard players set @s og_level 1
scoreboard players set @s og_xp 0
scoreboard players set @s og_gold 50
scoreboard players set @s og_sp 0
scoreboard players set @s og_class 0
scoreboard players set @s og_quest 0
scoreboard players set @s og_rep 0
tellraw @s {"rawtext":[{"text":"§6SATISFY PROFILE CREATED!§r\n§eLevel 1 Adventurer | 50 Gold\n§7Use /function og/menu/main"}]}
