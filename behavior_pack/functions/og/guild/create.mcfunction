execute if entity @s[tag=og_guild_member] run tellraw @s {"rawtext":[{"text":"§eYou already belong to the Adventurers Guild."}]}
execute unless entity @s[tag=og_guild_member] run tag @s add og_guild_new_member
execute if entity @s[tag=og_guild_new_member] unless score $og_guild_exists og_guild matches 1.. run tag @s add og_guild_founder_now
execute if entity @s[tag=og_guild_founder_now] run scoreboard players set $og_guild_exists og_guild 1
execute if entity @s[tag=og_guild_new_member] run scoreboard players set @s og_guild_member 1
execute if entity @s[tag=og_guild_founder_now] run scoreboard players set @s og_guild_rank 3
execute if entity @s[tag=og_guild_new_member,tag=!og_guild_founder_now] run scoreboard players set @s og_guild_rank 1
execute if entity @s[tag=og_guild_new_member] run tag @s add og_guild_member
execute unless score $og_guild_bank og_guild matches 0.. run scoreboard players set $og_guild_bank og_guild 0
execute if entity @s[tag=og_guild_founder_now] run tellraw @s {"rawtext":[{"text":"§6Adventurers Guild§a founded! You are the Founder. Invite players with /function og/guild/invite."}]}
execute if entity @s[tag=og_guild_new_member,tag=!og_guild_founder_now] run tellraw @s {"rawtext":[{"text":"§aYou joined the existing Adventurers Guild as a Member."}]}
tag @s remove og_guild_new_member
tag @s remove og_guild_founder_now
