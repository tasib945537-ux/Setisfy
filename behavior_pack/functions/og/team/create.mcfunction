execute if entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§eYou are already in a Party."}]}
execute unless entity @s[tag=og_party_member] unless score $og_party_exists og_party matches 1.. run tag @s add og_party_new
execute if entity @s[tag=og_party_new] run scoreboard players set $og_party_exists og_party 1
execute if entity @s[tag=og_party_new] run tag @s add og_party_member
execute if entity @s[tag=og_party_new] run tag @s add og_party_leader
execute if entity @s[tag=og_party_new] run tellraw @s {"rawtext":[{"text":"§bParty created! Use /function og/team/invite to invite the nearest player."}]}
execute unless entity @s[tag=og_party_member] if score $og_party_exists og_party matches 1.. run tellraw @s {"rawtext":[{"text":"§cA Party already exists in this world. Ask its leader for an invite."}]}
tag @s remove og_party_new
