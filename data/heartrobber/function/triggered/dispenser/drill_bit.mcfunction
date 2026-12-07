execute store result score @s heartrobber_compare run function heartrobber:triggered/dispenser/dispensed_direction_naive
execute if score @s heartrobber_compare matches 0 run return 0
execute unless block ~ ~ ~ #heartrobber:unbreakable run function heartrobber:triggered/dispenser/break_block
execute if items entity @s contents *[damage=250] run return run kill @s
data modify storage heartrobber:temp compare set from entity @s Item
function heartrobber:triggered/dispenser/backtrack_into_dispenser {function:"heartrobber:triggered/dispenser/populate {source:'storage heartrobber:temp compare'}"}
kill