execute unless entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§cYou are not in a Party."}]}
tag @s remove og_party_member
tag @s remove og_party_leader
tellraw @s {"rawtext":[{"text":"§eYou left the Party."}]}
