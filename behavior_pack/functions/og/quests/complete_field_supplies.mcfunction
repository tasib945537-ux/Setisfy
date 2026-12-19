execute if entity @s[hasitem={item=wheat,quantity=16..}] run function og/quests/reward_field_supplies
execute unless entity @s[hasitem={item=wheat,quantity=16..}] run tellraw @s {"rawtext":[{"text":"§cYou need 16 wheat to complete this quest. Bring the supplies to the Guild Board."}]}
