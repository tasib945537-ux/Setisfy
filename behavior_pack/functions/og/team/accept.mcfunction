execute unless entity @s[tag=og_party_invited] run tellraw @s {"rawtext":[{"text":"§cYou do not have a Party invitation."}]}
execute if entity @s[tag=og_party_invited] run tag @s add og_party_member
tag @s remove og_party_invited
execute if entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§aYou joined the Party! Stay together and explore as a team."}]}
