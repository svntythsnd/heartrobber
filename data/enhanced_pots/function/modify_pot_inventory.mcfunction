$data modify entity @n[type=item,nbt={Age:$(Age)s,Item:{id:"$(id)"}},distance=..1] Item set value {id:"$(id)",count:$(count),components:$(components)}
$tag @n[type=item,nbt={Age:$(Age)s,Item:{id:"$(id)"}},distance=..1] add enhanced_pots.true_item
execute as @n[type=item,tag=enhanced_pots.true_item,distance=..1] run function enhanced_pots:normalize_self
$execute if data entity @n[type=item,tag=enhanced_pots.true_item,distance=..1] {Item:{id:"minecraft:decorated_pot"}} run data merge entity @n[type=item,nbt={Age:$(Age)s,Item:{id:"$(id)"}},distance=..1,tag=!enhanced_pots.true_item] {Item:{count:1},Tags:["enhanced_pots.true_item"]}
$kill @e[type=item,nbt={Age:$(Age)s,Item:{id:"$(id)"}},distance=..1,tag=!enhanced_pots.true_item]