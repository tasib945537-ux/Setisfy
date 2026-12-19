execute if entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§cYou are already in a party."}]}
execute unless entity @s[tag=og_party_member] run tag @s add og_party_member
execute unless entity @s[tag=og_party_member] run tag @s add og_party_leader
execute if entity @s[tag=og_party_member] unless entity @s[tag=og_party_leader] run tag @s add og_party_leader
tellraw @s {"rawtext":[{"text":"§bParty created! Use /function og/team/invite to invite the nearest player."}]}
