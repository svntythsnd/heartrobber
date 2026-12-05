$execute unless score @s heartrobber_maj_version matches $(maj).. run return run function heartrobber:player_schema/$(maj).$(min).$(patch)
$execute unless score @s heartrobber_maj_version matches $(maj) run return 0
$execute unless score @s heartrobber_min_version matches $(min).. run return run function heartrobber:player_schema/$(maj).$(min).$(patch)
$execute if score @s heartrobber_min_version matches $(min) if score @s heartrobber_patch_version matches 0.. unless score @s heartrobber_patch_version matches $(patch).. run function heartrobber:player_schema/$(maj).$(min).$(patch)