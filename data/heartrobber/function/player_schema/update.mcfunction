function heartrobber:player_schema/match {maj:1,min:9,patch:13}

scoreboard players operation @s heartrobber_maj_version = maj heartrobber_version
scoreboard players operation @s heartrobber_min_version = min heartrobber_version
execute if score patch heartrobber_version matches 0.. run return run scoreboard players operation @s heartrobber_patch_version = patch heartrobber_version
scoreboard players reset @s heartrobber_patch_version