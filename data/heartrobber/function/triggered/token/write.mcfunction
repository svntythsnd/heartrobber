advancement revoke @s only heartrobber:using_tag_and_inscriber_on_token
execute unless data entity @s SelectedItem.components."minecraft:custom_name" run return 0
data modify storage heartrobber:temp card.UUID set from entity @s UUID
data modify storage heartrobber:temp card.extra set value [""]
data modify storage heartrobber:temp card.extra[0] set from entity @s SelectedItem.components."minecraft:custom_name"
data modify storage heartrobber:temp card.custom_data set value {"heartrobber:type":39b}
data modify storage heartrobber:temp card.custom_data."heartrobber:uuid" set from entity @s UUID
data modify storage heartrobber:temp card.custom_data."heartrobber:signature" set from entity @s SelectedItem.components."minecraft:custom_name"
loot spawn ~ ~ ~ loot heartrobber:player_head
tag @n[type=item,nbt={Item:{id:"minecraft:player_head"},Age:0s},distance=..0.01] add heartrobber_temp_playerhead
execute as @n[tag=heartrobber_temp_playerhead,distance=..0.01] run data modify storage heartrobber:temp card.name set from entity @s Item.components."minecraft:profile".name
kill @n[tag=heartrobber_temp_playerhead,distance=..0.01]
function heartrobber:triggered/token/set_lore with storage heartrobber:temp card