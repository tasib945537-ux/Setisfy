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
scoreboard objectives add og_guild_member dummy GuildMember
scoreboard objectives add og_guild_rank dummy GuildRank
scoreboard objectives add og_guild dummy GuildBank
scoreboard objectives add og_party dummy Party
scoreboard objectives add og_skilltemp dummy SkillPurchaseTemp
execute unless score @s og_skilltemp matches 0.. run scoreboard players set @s og_skilltemp 0
scoreboard objectives add og_warriorpower dummy SkillNode
scoreboard objectives add og_warriorguard dummy SkillNode
scoreboard objectives add og_archershot dummy SkillNode
scoreboard objectives add og_archerfocus dummy SkillNode
scoreboard objectives add og_mageember dummy SkillNode
scoreboard objectives add og_magemana dummy SkillNode
scoreboard objectives add og_roguestep dummy SkillNode
scoreboard objectives add og_rogueedge dummy SkillNode
scoreboard objectives add og_clericheal dummy SkillNode
scoreboard objectives add og_clericward dummy SkillNode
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
execute unless score @s og_warriorpower matches 0.. run scoreboard players set @s og_warriorpower 0
execute unless score @s og_warriorguard matches 0.. run scoreboard players set @s og_warriorguard 0
execute unless score @s og_archershot matches 0.. run scoreboard players set @s og_archershot 0
execute unless score @s og_archerfocus matches 0.. run scoreboard players set @s og_archerfocus 0
execute unless score @s og_mageember matches 0.. run scoreboard players set @s og_mageember 0
execute unless score @s og_magemana matches 0.. run scoreboard players set @s og_magemana 0
execute unless score @s og_roguestep matches 0.. run scoreboard players set @s og_roguestep 0
execute unless score @s og_rogueedge matches 0.. run scoreboard players set @s og_rogueedge 0
execute unless score @s og_clericheal matches 0.. run scoreboard players set @s og_clericheal 0
execute unless score @s og_clericward matches 0.. run scoreboard players set @s og_clericward 0
tellraw @s {"rawtext":[{"text":"§6SATISFY PROFILE READY!§r\n§eExisting progression is preserved.\n§7Use /function og/menu/main"}]}