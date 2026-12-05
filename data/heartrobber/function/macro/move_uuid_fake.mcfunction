$execute if score $(name) heartrobber_left matches 0.. run return run function heartrobber:macro/move_uuid_fake {old_name:"$(old_name)",name:"$(name).",UUID:$(UUID)}
$function heartrobber:macro/move_uuid_scoreboards_internal {old_name:"$(old_name)",name:"$(name)"}
$function heartrobber:macro/overwrite_uuid_name {name:"$(name)",UUID:$(UUID)}