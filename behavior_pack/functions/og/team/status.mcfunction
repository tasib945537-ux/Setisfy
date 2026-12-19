scoreboard players set #party_count og_party 0
execute as @a[tag=og_party_member] run scoreboard players add #party_count og_party 1
tellraw @s {"rawtext":[{"text":"§b§lPARTY STATUS§r\n§eMembers online: "},{"score":{"name":"#party_count","objective":"og_party"}},{"text":"\n§7Party membership is shown by the player tag og_party_member. Leader invites with /function og/team/invite."}]}
