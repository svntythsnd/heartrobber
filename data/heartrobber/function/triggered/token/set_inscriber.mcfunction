$item modify entity @s weapon.offhand {type:set_components,components:{item_model:"heartrobber:signed_tag_and_inscriber",custom_data:$(custom_data),lore:[{"color":"gray","italic":false,"text":"$(name)/","extra":$(extra)}]}}
advancement grant @s only heartrobber:metallurgy/sign_inscriber
playsound heartrobber:item.inscribed_token.sign player @a
execute if entity @s[gamemode=creative] run return 0
item modify entity @s weapon.mainhand {type:set_count,add:true,count:-1}