execute if entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§eYou are already in a Party."}]}
execute unless entity @s[tag=og_party_member] run tag @s add og_party_new
execute if entity @s[tag=og_party_new] run tag @s add og_party_member
execute if entity @s[tag=og_party_new] run tag @s add og_party_leader
execute if entity @s[tag=og_party_new] run tellraw @s {"rawtext":[{"text":"§bParty created! Use /function og/team/invite to invite the nearest player."}]}
tag @s remove og_party_new
