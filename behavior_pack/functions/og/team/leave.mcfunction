execute unless entity @s[tag=og_party_member] run tellraw @s {"rawtext":[{"text":"§cYou are not in a Party."}]}
execute if entity @s[tag=og_party_leader] run tag @s add og_party_disband_now
execute if entity @s[tag=og_party_disband_now] run tag @a[tag=og_party_member] remove og_party_member
execute if entity @s[tag=og_party_disband_now] run tag @a[tag=og_party_leader] remove og_party_leader
execute if entity @s[tag=og_party_disband_now] run tag @a[tag=og_party_invited] remove og_party_invited
execute if entity @s[tag=og_party_disband_now] run scoreboard players set $og_party_exists og_party 0
execute unless entity @s[tag=og_party_disband_now] run tag @s remove og_party_member
tag @s remove og_party_leader
tag @s remove og_party_disband_now
tellraw @s {"rawtext":[{"text":"§eYou left the Party. If you were the leader, the Party was disbanded."}]}
