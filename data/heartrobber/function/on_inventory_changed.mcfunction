function heartrobber:triggered/compat/start

clear @s *[custom_data~{"heartrobber:type":11b}]
clear @s *[custom_data~{"heartrobber:type":44b}]

execute if items entity @s container.* stone_pickaxe[!custom_data~{"heartrobber:type":37b}] run advancement grant @s only minecraft:story/upgrade_tools
execute if items entity @s container.* iron_pickaxe[!custom_data~{"heartrobber:type":37b}] run advancement grant @s only minecraft:story/iron_tools

execute if items entity @s container.* music_disc_cat[!custom_data~{"heartrobber:type":35b}] run advancement grant @s only heartrobber:adventure/all_discs cat
execute if function heartrobber:triggered/reconcile_foods/main_dish if function heartrobber:triggered/reconcile_foods/side_dish if function heartrobber:triggered/reconcile_foods/beverage run advancement grant @s only heartrobber:husbandry/full_meal

advancement revoke @s only heartrobber:inventory_update