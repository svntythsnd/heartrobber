$data modify storage heartrobber:temp compat.name set value "$(name)."
$data modify storage heartrobber:temp compat.old_name set value "$(name)"
data modify storage heartrobber:temp compat.UUID set value [I;0,0,0,0]
$execute store result storage heartrobber:temp compat.UUID[0] int 1 run scoreboard players get $(name) heartrobber_uuid0
$execute store result storage heartrobber:temp compat.UUID[1] int 1 run scoreboard players get $(name) heartrobber_uuid1
$execute store result storage heartrobber:temp compat.UUID[2] int 1 run scoreboard players get $(name) heartrobber_uuid2
$execute store result storage heartrobber:temp compat.UUID[3] int 1 run scoreboard players get $(name) heartrobber_uuid3
function heartrobber:macro/move_uuid_fake with storage heartrobber:temp compat