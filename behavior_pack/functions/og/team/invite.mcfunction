execute unless entity @s[tag=og_party_leader] run tellraw @s {"rawtext":[{"text":"§cOnly the Party Leader can invite players."}]}
execute if entity @s[tag=og_party_leader] if entity @a[r=8,c=1,tag=!og_party_member,tag=!og_party_invited] run tag @a[r=8,c=1,tag=!og_party_member,tag=!og_party_invited] add og_party_invited
execute if entity @s[tag=og_party_leader] if entity @a[r=8,c=1,tag=og_party_invited] run tellraw @a[r=8,c=1,tag=og_party_invited] {"rawtext":[{"text":"§bYou received a Party invite. Use /function og/team/accept to join."}]}
execute if entity @s[tag=og_party_leader] unless entity @a[r=8,c=1,tag=!og_party_member,tag=!og_party_invited] run tellraw @s {"rawtext":[{"text":"§cNo available player nearby (within 8 blocks)."}]}
