execute if items entity @s contents *[max_stack_size=64] run return 64
execute if items entity @s contents *[max_stack_size=16] run return 16
execute if items entity @s contents *[max_stack_size=1] run return 1
return run data get entity @s Item.components."minecraft:max_stack_size"