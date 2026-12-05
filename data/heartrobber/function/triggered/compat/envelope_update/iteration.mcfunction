execute unless data storage heartrobber:temp compat.queue[0] run return 0
data modify storage heartrobber:temp card.name set from storage heartrobber:temp compat.queue[0].components."minecraft:lore"[0].text
data modify storage heartrobber:temp card.extra set from storage heartrobber:temp compat.queue[0].components."minecraft:lore"[0].extra
execute unless function heartrobber:triggered/compat/envelope_update/get_uuid_bridge run return run function heartrobber:triggered/compat/envelope_update/skip
data modify storage heartrobber:temp card.UUID set from storage heartrobber:temp compat.queue[0].components."minecraft:custom_data"."heartrobber:uuid"
data modify storage heartrobber:temp card.Slot set from storage heartrobber:temp compat.queue[0].Slot
data modify storage heartrobber:temp card.custom_data set from storage heartrobber:temp compat.queue[0].components."minecraft:custom_data"
function heartrobber:macro/recall_uuid_name with storage heartrobber:temp card
data modify storage heartrobber:temp card.custom_data."heartrobber:uuid" set from storage heartrobber:temp card.UUID
function heartrobber:triggered/compat/envelope_update/process with storage heartrobber:temp card
data remove storage heartrobber:temp compat.queue[0]
function heartrobber:triggered/compat/envelope_update/iteration