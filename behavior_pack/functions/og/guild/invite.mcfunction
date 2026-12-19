execute unless entity @s[tag=og_guild_member] run tellraw @s {"rawtext":[{"text":"§cJoin the Adventurers Guild first."}]}
execute if entity @s[tag=og_guild_member] if entity @a[r=8,c=1,tag=!og_guild_member,tag=!og_guild_invited] run tag @a[r=8,c=1,tag=!og_guild_member,tag=!og_guild_invited] add og_guild_invited
execute if entity @s[tag=og_guild_member] if entity @a[r=8,c=1,tag=og_guild_invited] run tellraw @a[r=8,c=1,tag=og_guild_invited] {"rawtext":[{"text":"§eYou were invited to the Adventurers Guild. Use /function og/guild/accept to join."}]}
execute if entity @s[tag=og_guild_member] unless entity @a[r=8,c=1,tag=!og_guild_member,tag=!og_guild_invited] run tellraw @s {"rawtext":[{"text":"§cNo available player nearby (within 8 blocks)."}]}
