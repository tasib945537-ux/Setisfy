scoreboard objectives add og_level dummy Level
scoreboard objectives add og_xp dummy XP
scoreboard objectives add og_gold dummy Gold
scoreboard objectives add og_sp dummy SkillPoints
scoreboard objectives add og_class dummy Class
scoreboard objectives add og_job dummy Profession
scoreboard objectives add og_rank dummy AdventurerRank
scoreboard objectives add og_quest dummy Quest
scoreboard objectives add og_sidequest dummy SideQuest
scoreboard objectives add og_rep dummy Reputation
scoreboard objectives add og_gear dummy GearTier
execute unless score @s og_gear matches 0.. run scoreboard players set @s og_gear 0
scoreboard objectives add og_guild_member dummy GuildMember
scoreboard objectives add og_guild_rank dummy GuildRank
scoreboard objectives add og_guild dummy GuildBank
scoreboard objectives add og_party dummy Party
execute unless score @s og_level matches 1.. run scoreboard players set @s og_level 1
execute unless score @s og_xp matches 0.. run scoreboard players set @s og_xp 0
execute unless score @s og_gold matches 0.. run scoreboard players set @s og_gold 50
execute unless score @s og_sp matches 0.. run scoreboard players set @s og_sp 0
execute unless score @s og_class matches 0.. run scoreboard players set @s og_class 0
execute unless score @s og_job matches 0.. run scoreboard players set @s og_job 0
execute unless score @s og_rank matches 0.. run scoreboard players set @s og_rank 0
execute unless score @s og_quest matches 0.. run scoreboard players set @s og_quest 0
execute unless score @s og_rep matches 0.. run scoreboard players set @s og_rep 0
execute unless score @s og_guild_member matches 0.. run scoreboard players set @s og_guild_member 0
execute unless score @s og_guild_rank matches 0.. run scoreboard players set @s og_guild_rank 0
execute unless score $og_guild_bank og_guild matches 0.. run scoreboard players set $og_guild_bank og_guild 0
tellraw @s {"rawtext":[{"text":"§6SATISFY PROFILE READY!§r\n§eExisting level, XP, Gold and Guild data are preserved.\n§7Use /function og/menu/main"}]}