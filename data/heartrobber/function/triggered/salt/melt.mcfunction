data modify entity @s Age set value 20s
playsound heartrobber:item.salt.melt block @a
$execute unless dimension the_nether run return run setblock ~ ~ ~ $(block)
setblock ~ ~ ~ air
particle minecraft:large_smoke ~ ~ ~ 0.35 0.35 0.35 0.02 8
playsound block.water.evaporate block