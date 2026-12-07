execute store result score @s heartrobber_compare run data get entity @s Item.count
execute store result score @s heartrobber_compare2 run function enhanced_pots:get_stack_size
scoreboard players operation @s heartrobber_compare -= @s heartrobber_compare2
execute if score @s heartrobber_compare matches ..0 run return 0
data modify storage enhanced_pots:broken_pot_data item set value {count:0,components:{},id:"minecraft:air"}
data modify storage enhanced_pots:broken_pot_data item merge from entity @s Item
data modify storage enhanced_pots:broken_pot_data item.Motion set from entity @s Motion
function heartrobber:math/item_boost
execute store result entity @s Item.count int 1 run scoreboard players get @s heartrobber_compare2
execute store result storage enhanced_pots:broken_pot_data item.count int 1 run scoreboard players get @s heartrobber_compare
execute at @s run function enhanced_pots:summon_pot_extra with storage enhanced_pots:broken_pot_data item