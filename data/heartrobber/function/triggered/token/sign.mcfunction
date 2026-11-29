advancement revoke @s only heartrobber:using_token
execute if data entity @s equipment.offhand.components."minecraft:custom_data"."heartrobber:signature" run return 0
data modify storage heartrobber:temp card.custom_data."heartrobber:signature" set from entity @s SelectedItem.components."minecraft:custom_data"."heartrobber:signature"
data modify storage heartrobber:temp card.extra set value [""]
data modify storage heartrobber:temp card.extra[0] set from storage heartrobber:temp card.custom_data."heartrobber:signature"
data modify storage heartrobber:temp card.custom_data."heartrobber:uuid" set from entity @s SelectedItem.components."minecraft:custom_data"."heartrobber:uuid"
data modify storage heartrobber:temp card.custom_data."heartrobber:type" set value 4b
function heartrobber:macro/recall_uuid_name with storage heartrobber:temp card
function heartrobber:triggered/token/set_inscriber with storage heartrobber:temp card