execute if data storage heartrobber:temp compat.queue[0].components."minecraft:custom_data"."heartrobber:uuid" run return run function heartrobber:triggered/compat/envelope_update/transfer_name
$execute unless score $(name) heartrobber_left matches 0.. run return 0
data modify storage heartrobber:temp card.UUID set value [I;0,0,0,0]
$execute store result storage heartrobber:temp card.UUID[0] int 1 run scoreboard players get $(name) heartrobber_uuid0
$execute store result storage heartrobber:temp card.UUID[1] int 1 run scoreboard players get $(name) heartrobber_uuid1
$execute store result storage heartrobber:temp card.UUID[2] int 1 run scoreboard players get $(name) heartrobber_uuid2
$execute store result storage heartrobber:temp card.UUID[3] int 1 run scoreboard players get $(name) heartrobber_uuid3
return 1