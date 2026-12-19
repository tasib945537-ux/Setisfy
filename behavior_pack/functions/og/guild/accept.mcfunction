execute unless entity @s[tag=og_guild_invited] run tellraw @s {"rawtext":[{"text":"§cYou do not have a Guild invitation."}]}
execute if entity @s[tag=og_guild_invited] run scoreboard players set @s og_guild_member 1
execute if entity @s[tag=og_guild_invited] run scoreboard players set @s og_guild_rank 1
execute if entity @s[tag=og_guild_invited] run tag @s remove og_guild_invited
execute if score @s og_guild_member matches 1.. run tag @s add og_guild_member
execute if score @s og_guild_member matches 1.. run tellraw @s {"rawtext":[{"text":"§aWelcome to the Adventurers Guild! Check /function og/guild/status."}]}
