$scoreboard players reset $(name) heartrobber_health
$scoreboard players reset $(name) heartrobber_mail_seal_cooldown
$scoreboard players reset $(name) heartrobber_molasses_count
$scoreboard players reset $(name) heartrobber_molasses_deposited
$scoreboard players reset $(name) heartrobber_ate_honey
$scoreboard players reset $(name) heartrobber_ate_cookie
$scoreboard players reset $(name) heartrobber_ate_cake
$scoreboard players reset $(name) heartrobber_maj_version
$scoreboard players reset $(name) heartrobber_min_version
$scoreboard players reset $(name) heartrobber_patch_version
$scoreboard players reset $(name) heartrobber_left
$scoreboard players reset $(name) heartrobber_uuid0
$scoreboard players reset $(name) heartrobber_uuid1
$scoreboard players reset $(name) heartrobber_uuid2
$scoreboard players reset $(name) heartrobber_uuid3
$scoreboard players operation $(name) heartrobber_health = $(old_name) heartrobber_health
$scoreboard players operation $(name) heartrobber_mail_seal_cooldown = $(old_name) heartrobber_mail_seal_cooldown
$scoreboard players operation $(name) heartrobber_molasses_count = $(old_name) heartrobber_molasses_count
$scoreboard players operation $(name) heartrobber_molasses_deposited = $(old_name) heartrobber_molasses_deposited
$scoreboard players operation $(name) heartrobber_ate_honey = $(old_name) heartrobber_ate_honey
$scoreboard players operation $(name) heartrobber_ate_cookie = $(old_name) heartrobber_ate_cookie
$scoreboard players operation $(name) heartrobber_ate_cake = $(old_name) heartrobber_ate_cake
$scoreboard players operation $(name) heartrobber_maj_version = $(old_name) heartrobber_maj_version
$scoreboard players operation $(name) heartrobber_min_version = $(old_name) heartrobber_min_version
$scoreboard players operation $(name) heartrobber_patch_version = $(old_name) heartrobber_patch_version
$scoreboard players operation $(name) heartrobber_left = $(old_name) heartrobber_left
$scoreboard players operation $(name) heartrobber_uuid0 = $(old_name) heartrobber_uuid0
$scoreboard players operation $(name) heartrobber_uuid1 = $(old_name) heartrobber_uuid1
$scoreboard players operation $(name) heartrobber_uuid2 = $(old_name) heartrobber_uuid2
$scoreboard players operation $(name) heartrobber_uuid3 = $(old_name) heartrobber_uuid3
$scoreboard players reset $(old_name) heartrobber_health
$scoreboard players reset $(old_name) heartrobber_mail_seal_cooldown
$scoreboard players reset $(old_name) heartrobber_molasses_count
$scoreboard players reset $(old_name) heartrobber_molasses_deposited
$scoreboard players reset $(old_name) heartrobber_ate_honey
$scoreboard players reset $(old_name) heartrobber_ate_cookie
$scoreboard players reset $(old_name) heartrobber_ate_cake
$scoreboard players reset $(old_name) heartrobber_maj_version
$scoreboard players reset $(old_name) heartrobber_min_version
$scoreboard players reset $(old_name) heartrobber_patch_version
$scoreboard players reset $(old_name) heartrobber_left
$scoreboard players reset $(old_name) heartrobber_uuid0
$scoreboard players reset $(old_name) heartrobber_uuid1
$scoreboard players reset $(old_name) heartrobber_uuid2
$scoreboard players reset $(old_name) heartrobber_uuid3
$data remove storage heartrobber:mail envelopes[{sender:$(name)}]
$execute unless data storage heartrobber:mail envelopes[{sender:$(old_name)}] run return 0
$data modify storage heartrobber:mail envelopes[{sender:$(old_name)}].components."minecraft:lore"[0].text set value $(name)
$data modify storage heartrobber:mail envelopes[{sender:$(old_name)}].sender set value $(name)