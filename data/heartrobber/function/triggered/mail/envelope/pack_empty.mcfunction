advancement revoke @s only heartrobber:using_empty_envelope_off
execute if data entity @s SelectedItem run return 0
swing @s offhand
playsound heartrobber:item.envelope.close player @a
data modify storage heartrobber:mail temp.recipient set from entity @s equipment.offhand.components."minecraft:custom_name"
item modify entity @s weapon.offhand {type:set_components,components:{max_stack_size:1,item_model:"heartrobber:envelope",item_name:{"translate":"item.heartrobber.envelope", "fallback":"item.heartrobber.envelope"},"!custom_name":{}}}
data modify storage heartrobber:mail temp.UUID set from entity @s UUID
function heartrobber:macro/recall_uuid_name with storage heartrobber:mail temp
data modify storage heartrobber:mail temp.custom_data set value {"heartrobber:type":19b,"heartrobber:sent":false,"heartrobber:envelope":{id:"minecraft:air",components:{},count:1}}
data modify storage heartrobber:mail temp.custom_data."heartrobber:uuid" set from storage heartrobber:mail temp.UUID
function heartrobber:triggered/mail/envelope/set_route with storage heartrobber:mail temp