execute if block ~ ~ ~ water run setblock ~ ~ ~ air
execute store result score @s heartrobber_compare run random value 0..3
execute if items entity @s contents *[custom_data~{"heartrobber:silk_touch":0b}] run function heartrobber:triggered/mineral_ore_xp
kill @s