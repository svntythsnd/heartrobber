data modify storage heartrobber:mail temp.recipient set from entity @s SelectedItem.components."minecraft:custom_name"
item replace entity @s weapon.offhand from entity @s weapon.mainhand
item modify entity @s weapon.offhand {type:set_count,count:1}
item modify entity @s weapon.mainhand {type:set_count,count:-1,add:true}
item modify entity @s weapon.offhand {type:set_components,components:{max_stack_size:1,item_model:"heartrobber:envelope",item_name:{"translate":"item.heartrobber.envelope", "fallback":"item.heartrobber.envelope"},"!custom_name":{}}}
data modify storage heartrobber:mail temp.UUID set from entity @s UUID
$data modify storage heartrobber:mail temp.custom_data set value {"heartrobber:type":19b,"heartrobber:sent":false,"heartrobber:envelope":{id:"$(id)",components:$(components),count:$(count)}}
data modify storage heartrobber:mail temp.custom_data."heartrobber:uuid" set from storage heartrobber:mail temp.UUID
function heartrobber:macro/recall_uuid_name with storage heartrobber:mail temp
function heartrobber:triggered/mail/envelope/set_route with storage heartrobber:mail temp