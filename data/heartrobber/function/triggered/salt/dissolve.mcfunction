playsound heartrobber:item.salt.dissolve neutral @a
particle item{item:{id:"minecraft:clock",components:{item_model:"heartrobber:salt"}}} ~ ~0.3 ~ 0.05 0.05 0.05 0.01 2
data modify entity @s Age set value 70
item modify entity @s contents {type:set_count,count:-1,add:true}