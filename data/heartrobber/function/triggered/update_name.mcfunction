loot spawn ~ ~ ~ loot heartrobber:player_head
tag @n[type=item,nbt={Item:{id:"minecraft:player_head"},Age:0s},distance=..0.01] add heartrobber_temp_playerhead
data modify storage heartrobber:temp card.name set from entity @n[tag=heartrobber_temp_playerhead,distance=..0.01] Item.components."minecraft:profile".name
data modify storage heartrobber:temp card.UUID set from entity @s UUID
data modify storage heartrobber:mail temp.recipient set from storage heartrobber:temp card.name
function heartrobber:macro/save_uuid_name with storage heartrobber:temp card
execute store result score @s heartrobber_uuid0 run data get entity @s UUID[0]
execute store result score @s heartrobber_uuid1 run data get entity @s UUID[1]
execute store result score @s heartrobber_uuid2 run data get entity @s UUID[2]
execute store result score @s heartrobber_uuid3 run data get entity @s UUID[3]
function heartrobber:triggered/mail/send_append with storage heartrobber:mail temp
kill @n[tag=heartrobber_temp_playerhead,distance=..0.01]