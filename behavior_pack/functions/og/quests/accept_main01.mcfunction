execute if score @s og_quest matches 0 run scoreboard players set @s og_quest 1
execute if score @s og_quest matches 1 run tellraw @s {"rawtext":[{"text":"§aMAIN QUEST ACCEPTED: FIRST DAY IN SATISFY\n§7Explore the village and speak to Rowan. Return to the Guild when ready."}]}
execute unless score @s og_quest matches 0..1 run tellraw @s {"rawtext":[{"text":"§eYour opening episode is already complete or active."}]}
