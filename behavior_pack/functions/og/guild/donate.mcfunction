execute unless entity @s[tag=og_guild_member] run tellraw @s {"rawtext":[{"text":"§cOnly Guild members can donate."}]}
execute if entity @s[tag=og_guild_member] if score @s og_gold matches 10.. run scoreboard players remove @s og_gold 10
execute if entity @s[tag=og_guild_member] if score @s og_gold matches ..9 run tellraw @s {"rawtext":[{"text":"§cYou need at least 10 Gold to donate."}]}
execute if entity @s[tag=og_guild_member] if score @s og_gold matches ..-1 run scoreboard players add $og_guild_bank og_guild 10
execute if entity @s[tag=og_guild_member] if score @s og_gold matches 0.. run scoreboard players add $og_guild_bank og_guild 10
