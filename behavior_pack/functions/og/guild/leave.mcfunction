execute unless entity @s[tag=og_guild_member] run tellraw @s {"rawtext":[{"text":"§cYou are not in the Adventurers Guild."}]}
execute if entity @s[tag=og_guild_member] run scoreboard players set @s og_guild_member 0
execute if entity @s[tag=og_guild_member] run scoreboard players set @s og_guild_rank 0
tag @s remove og_guild_member
tellraw @s {"rawtext":[{"text":"§eYou left the Adventurers Guild. Your personal Gold and XP were not changed."}]}
