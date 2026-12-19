execute if score @s og_quest matches 1 run tellraw @s {"rawtext":[{"text":"§aQUEST COMPLETE! §e+50 XP §6+20 Gold §a+5 Reputation\n§bEPISODE 02 UNLOCKED: THE BROKEN CARAVAN"}]}
execute if score @s og_quest matches 1 run scoreboard players add @s og_xp 50
execute if score @s og_quest matches 1 run scoreboard players add @s og_gold 20
execute if score @s og_quest matches 1 run scoreboard players add @s og_rep 5
execute if score @s og_quest matches 1 run scoreboard players set @s og_quest 2
execute unless score @s og_quest matches 1..2 run tellraw @s {"rawtext":[{"text":"§cAccept the opening quest first."}]}
