data modify storage heartrobber:temp card.UUID set from entity @s SelectedItem.components."minecraft:custom_data"."heartrobber:uuid"
data modify storage heartrobber:temp card.extra set value ["/","",": ",{"text":"","color":"gray"}]
data modify storage heartrobber:temp card.extra[1] set from entity @s SelectedItem.components."minecraft:custom_data"."heartrobber:signature"
data modify storage heartrobber:temp card.extra[3].text set from entity @s SelectedItem.components."minecraft:custom_name"
function heartrobber:macro/set_lore with storage heartrobber:temp card