scoreboard players add @s heartrobber_crystallizeTick 1
particle minecraft:snowflake ~ ~0.3 ~ 0.1 0.1 0.1 0 1 normal
execute unless predicate heartrobber:crystallization run return run scoreboard players reset @s heartrobber_crystallizeTick
execute unless score @s heartrobber_crystallizeTick matches 80.. run return 0
loot spawn ~ ~ ~ loot heartrobber:honey_crystallize
item modify entity @s container.0 {type:set_count,add:true,count:-1}
playsound heartrobber:item.honey.crystallize neutral @a
scoreboard players reset @s heartrobber_crystallizeTick