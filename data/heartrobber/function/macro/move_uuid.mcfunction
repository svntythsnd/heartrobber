$data modify storage heartrobber:temp compat.name set value "$(name)"
$data modify storage heartrobber:temp compat.old_name set from storage heartrobber:names "$(UUID)"
function heartrobber:macro/move_uuid_scoreboards with storage heartrobber:temp compat