advancement revoke @s only heartrobber:using_tag_and_inscriber_on_token
execute unless data entity @s SelectedItem.components."minecraft:custom_name" run return 0
data modify storage heartrobber:temp card.UUID set from entity @s UUID
data modify storage heartrobber:temp card.extra set value [""]
data modify storage heartrobber:temp card.extra[0] set from entity @s SelectedItem.components."minecraft:custom_name"
data modify storage heartrobber:temp card.custom_data set value {"heartrobber:type":39b}
data modify storage heartrobber:temp card.custom_data."heartrobber:uuid" set from entity @s UUID
data modify storage heartrobber:temp card.custom_data."heartrobber:signature" set from entity @s SelectedItem.components."minecraft:custom_name"
function heartrobber:macro/recall_uuid_name with storage heartrobber:temp card
function heartrobber:triggered/token/set_lore with storage heartrobber:temp card