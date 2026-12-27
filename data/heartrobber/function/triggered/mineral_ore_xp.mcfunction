scoreboard players remove @s heartrobber_compare 1
execute if predicate {type:random_chance,chance:0.5} run summon experience_orb ~ ~ ~ {Value:1s}
execute if score @s heartrobber_compare matches 1.. run function heartrobber:triggered/mineral_ore_xp