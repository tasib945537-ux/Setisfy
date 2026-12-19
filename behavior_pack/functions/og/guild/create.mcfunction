execute if score @s og_guild_member matches 1.. run tellraw @s {"rawtext":[{"text":"§cYou are already in the Adventurers Guild."}]}
execute unless score @s og_guild_member matches 1.. run scoreboard players set @s og_guild_member 1
execute unless score @s og_guild_member matches 2.. run scoreboard players set @s og_guild_rank 3
execute unless score $og_guild_bank og_guild matches 0.. run scoreboard players set $og_guild_bank og_guild 0
tag @s add og_guild_member
tellraw @s {"rawtext":[{"text":"§6Adventurers Guild§a: membership activated. You are a Guild Leader for this world. Use /function og/guild/invite to invite a nearby player."}]}
