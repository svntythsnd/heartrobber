data remove storage heartrobber:temp saltables.food
$execute unless data storage heartrobber:saltables $(id) run return 0
$execute unless data storage heartrobber:saltables $(id).saturation run return run data modify storage heartrobber:temp saltables.food set from entity @s equipment.offhand.components."minecraft:food"
$data modify storage heartrobber:temp saltables.food set from storage heartrobber:saltables $(id)
return 1