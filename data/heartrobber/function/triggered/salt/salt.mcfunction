advancement revoke @s only heartrobber:using_salt
execute unless items entity @s weapon.offhand * run return 0
execute if items entity @s weapon.offhand *[custom_data~{"heartrobber:salted":1b}] run return 0
function heartrobber:triggered/salt/get_id
execute unless function heartrobber:triggered/salt/is_saltable_bridge run return 0
data modify storage heartrobber:temp saltables.components set value {}
data modify storage heartrobber:temp saltables.components set from entity @s equipment.offhand.components
data modify storage heartrobber:temp saltables.food.saturation_factor set compute default float {type:div,left:{type:storage,storage:"heartrobber:temp",path:saltables.food.saturation},right:{type:storage,storage:"heartrobber:temp",path:saltables.food.nutrition}}
data modify storage heartrobber:temp saltables.food.nutrition set compute default integer {type:add,inputs:[{type:storage,storage:"heartrobber:temp",path:saltables.food.nutrition},2]}
data modify storage heartrobber:temp saltables.food.saturation set compute default float {type:mul,inputs:[{type:storage,storage:"heartrobber:temp",path:saltables.food.nutrition},{type:storage,storage:"heartrobber:temp",path:saltables.food.saturation_factor}]}
data remove storage heartrobber:temp saltables.food.saturation_factor
data modify storage heartrobber:temp saltables.components."minecraft:lore" set value []
data modify storage heartrobber:temp saltables.components."minecraft:lore" set from entity @s equipment.offhand.components."minecraft:lore"
data modify storage heartrobber:temp saltables.components."minecraft:custom_data" merge value {"heartrobber:salted":1b}
data modify storage heartrobber:temp saltables.components."minecraft:lore" append value {translate:gui.heartrobber.salted,color:gray,italic:0b}
item modify entity @s[gamemode=!creative] weapon.mainhand {type:set_count,count:-1,add:true}
data modify storage heartrobber:temp saltables.id set from entity @s equipment.offhand.id
data modify storage heartrobber:temp saltables.components."minecraft:food" set from storage heartrobber:temp saltables.food
data modify storage heartrobber:temp saltables.UUID set from entity @s UUID
execute if items entity @s weapon.offhand *[custom_data~{"heartrobber:type":34b}] run data modify storage heartrobber:temp saltables.components."minecraft:item_model" set value "heartrobber:salted_caramel"
swing
playsound heartrobber:item.salt.salt player @a
advancement grant @s only heartrobber:husbandry/salted_food
function heartrobber:triggered/salt/summon_item with storage heartrobber:temp saltables
item modify entity @s weapon.offhand {type:set_count,count:-1,add:true}