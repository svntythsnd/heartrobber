execute unless data storage heartrobber:temp compat.queue[0] run return 0
data modify storage heartrobber:temp card.UUID set from storage heartrobber:temp compat.queue[0].components."minecraft:custom_data"."heartrobber:uuid"
data modify storage heartrobber:temp card.Slot set from storage heartrobber:temp compat.queue[0].Slot
data modify storage heartrobber:temp card.extra set from storage heartrobber:temp compat.queue[0].components."minecraft:lore"[0].extra
function heartrobber:macro/recall_uuid_name with storage heartrobber:temp card
function heartrobber:triggered/compat/signature_update/process with storage heartrobber:temp card
data remove storage heartrobber:temp compat.queue[0]
function heartrobber:triggered/compat/signature_update/iteration