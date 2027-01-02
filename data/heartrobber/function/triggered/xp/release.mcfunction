execute store result score @s heartrobber_compare run data get entity @s SelectedItem.components."minecraft:damage"
execute store result score @s heartrobber_compare3 run data get entity @s SelectedItem.components."minecraft:max_damage"
execute unless score @s heartrobber_compare < @s heartrobber_compare3 run return 0
scoreboard players add @s heartrobber_compare 1
scoreboard players operation @s heartrobber_compare2 = @s heartrobber_compare3
scoreboard players operation @s heartrobber_compare2 -= @s heartrobber_compare
execute store result storage heartrobber:temp xp.damage int 1 run scoreboard players get @s heartrobber_compare
execute store result storage heartrobber:temp xp.val int 1 run scoreboard players get @s heartrobber_compare2
execute store result storage heartrobber:temp xp.max int 1 run scoreboard players get @s heartrobber_compare3
data modify storage heartrobber:temp xp.hand set value "mainhand"
function heartrobber:macro/set_xp_lore with storage heartrobber:temp xp
execute anchored eyes unless block ^ ^ ^2 sculk_catalyst run return run summon minecraft:experience_orb ^ ^ ^2 {Value:1}
data modify storage heartrobber:temp xp.cursor set value {charge:1,decay_delay:1,update_delay:0,pos:[I;]}
execute anchored eyes run data modify storage heartrobber:temp xp.cursor.pos append from block ^ ^ ^2 x
execute anchored eyes run data modify storage heartrobber:temp xp.cursor.pos append from block ^ ^ ^2 y
execute anchored eyes run data modify storage heartrobber:temp xp.cursor.pos append from block ^ ^ ^2 z
execute anchored eyes run data modify block ^ ^ ^2 cursors append from storage heartrobber:temp xp.cursor
advancement grant @s only heartrobber:adventure/feed_sculk