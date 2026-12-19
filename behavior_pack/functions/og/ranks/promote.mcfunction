execute if score @s og_level matches 50.. if score @s og_rep matches 350.. run scoreboard players set @s og_rank 7
execute if score @s og_level matches 40.. if score @s og_rep matches 200.. if score @s og_rank matches 0..6 run scoreboard players set @s og_rank 6
execute if score @s og_level matches 30.. if score @s og_rep matches 100.. if score @s og_rank matches 0..5 run scoreboard players set @s og_rank 5
execute if score @s og_level matches 20.. if score @s og_rep matches 50.. if score @s og_rank matches 0..4 run scoreboard players set @s og_rank 4
execute if score @s og_level matches 10.. if score @s og_rep matches 25.. if score @s og_rank matches 0..3 run scoreboard players set @s og_rank 3
execute if score @s og_level matches 5.. if score @s og_rep matches 10.. if score @s og_rank matches 0..2 run scoreboard players set @s og_rank 2
execute if score @s og_rank matches 0 if score @s og_level matches 1.. run scoreboard players set @s og_rank 1
tellraw @s {"rawtext":[{"text":"§eRank check complete. §7Use /function og/status to view your current rank."}]}