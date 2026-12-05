advancement revoke @s only heartrobber:using_tag_and_inscriber
execute unless data entity @s SelectedItem.components."minecraft:custom_name" run return 0
execute if data entity @s SelectedItem.components."minecraft:custom_data"."heartrobber:signature" run return run function heartrobber:triggered/token/write_card
data modify storage heartrobber:temp card.UUID set from entity @s UUID
data modify storage heartrobber:temp card.extra set value [": ",{"text":"","color":"gray"}]
data modify storage heartrobber:temp card.extra[1].text set from entity @s SelectedItem.components."minecraft:custom_name"
function heartrobber:macro/recall_uuid_name with storage heartrobber:temp card
function heartrobber:macro/set_lore with storage heartrobber:temp card