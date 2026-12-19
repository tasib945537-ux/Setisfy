execute if entity @s[tag=og_guild_member] run tellraw @s {"rawtext":[{"text":"§eYou already belong to the Adventurers Guild."}]}
execute unless entity @s[tag=og_guild_member] run scoreboard players set @s og_guild_member 1
execute unless entity @s[tag=og_guild_member] run scoreboard players set @s og_guild_rank 3
execute unless entity @s[tag=og_guild_member] run tag @s add og_guild_member
execute unless score $og_guild_bank og_guild matches 0.. run scoreboard players set $og_guild_bank og_guild 0
execute if entity @s[tag=og_guild_member] run tellraw @s {"rawtext":[{"text":"§6Adventurers Guild§a is ready. You are a Guild Founder if you created it first. Use /function og/guild/invite to invite a nearby player."}]}
