item modify entity @s weapon.offhand {type:set_components,components:{custom_data:{"heartrobber:type":4b},"!lore":{},item_model:"heartrobber:tag_and_inscriber"}}
playsound heartrobber:item.correction_fluid.clean_container player @a
advancement grant @s only heartrobber:brewing/clear_inscriber
execute as @s[gamemode=!creative] run function heartrobber:triggered/correction_fluid/deplete
return 1