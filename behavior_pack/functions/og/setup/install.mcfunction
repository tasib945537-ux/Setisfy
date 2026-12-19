scoreboard objectives add og_level dummy Level
scoreboard objectives add og_xp dummy XP
scoreboard objectives add og_gold dummy Gold
scoreboard objectives add og_sp dummy SkillPoints
scoreboard objectives add og_class dummy Class
scoreboard objectives add og_quest dummy Quest
scoreboard objectives add og_rep dummy Reputation
scoreboard objectives add og_guild_member dummy GuildMember
scoreboard objectives add og_guild_rank dummy GuildRank
scoreboard objectives add og_guild dummy GuildBank
scoreboard objectives add og_party dummy Party
scoreboard players set @s og_level 1
scoreboard players set @s og_xp 0
scoreboard players set @s og_gold 50
scoreboard players set @s og_sp 0
scoreboard players set @s og_class 0
scoreboard players set @s og_quest 0
scoreboard players set @s og_rep 0
scoreboard players set @s og_guild_member 0
scoreboard players set @s og_guild_rank 0
execute unless score $og_guild_bank og_guild matches 0.. run scoreboard players set $og_guild_bank og_guild 0
tellraw @s {"rawtext":[{"text":"§6SATISFY PROFILE CREATED!§r\n§eLevel 1 Adventurer | 50 Gold\n§7Use /function og/menu/main"}]}
