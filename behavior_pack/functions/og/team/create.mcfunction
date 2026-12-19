execute if entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§eYou are already in a Party."}]}
execute unless entity @s[tag=og_party_member] run tag @s add og_party_member
execute unless entity @s[tag=og_party_member] run tag @s add og_party_leader
execute unless entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§bParty created! Use /function og/team/invite to invite the nearest player."}]}
