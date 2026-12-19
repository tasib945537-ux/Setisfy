execute unless entity @s[tag=og_guild_member] run tellraw @s {"rawtext":[{"text":"§cOnly Guild members can donate."}]}
execute if entity @s[tag=og_guild_member] if score @s og_gold matches 10.. run tag @s add og_donate_success
execute if entity @s[tag=og_donate_success] run scoreboard players remove @s og_gold 10
execute if entity @s[tag=og_donate_success] run scoreboard players add $og_guild_bank og_guild 10
execute if entity @s[tag=og_donate_success] run tellraw @s {"rawtext":[{"text":"§aYou donated 10 Gold to the Guild Bank."}]}
execute if entity @s[tag=og_guild_member,tag=!og_donate_success] run tellraw @s {"rawtext":[{"text":"§cYou need at least 10 Gold to donate."}]}
tag @s remove og_donate_success
