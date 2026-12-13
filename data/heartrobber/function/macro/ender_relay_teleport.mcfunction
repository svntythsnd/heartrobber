$execute store success score @s heartrobber_compare run forceload add $(x) $(z)
execute store success score @s heartrobber_compare2 run forceload add ~ ~
$execute unless block $(x) $(y) $(z) lodestone run return run function heartrobber:macro/ender_relay_close_teleport {x:$(x),z:$(z)}
execute if entity @s[type=item] if data entity @s data.Thrower run function heartrobber:macro/end_relay_throw_advancement with entity @s data
$execute positioned $(x) $(y) $(z) run tp @s ~ ~1 ~
execute store result score @s heartrobber_compare4 run random value 1..4 heartrobber:blocks/ender_relay/item_decay
execute if score @s heartrobber_compare4 matches 4 run item modify block ~ ~-0.5 ~ container.0 {type:set_count,count:-1,add:true}
$execute positioned $(x) $(y) $(z) run particle minecraft:portal ~ ~1.25 ~ 0.1 0.2 0.1 0.5 30 force
advancement grant @s only heartrobber:end/relay
$execute positioned $(x) $(y) $(z) run playsound heartrobber:block.lodestone.teleport block @a
execute align xyz positioned ~0.5 ~ ~0.5 run particle minecraft:reverse_portal ~ ~0.4 ~ 0.2 0.1 0.2 1 30 normal
execute align xyz positioned ~0.5 ~ ~0.5 run playsound heartrobber:block.ender_relay.teleport block @a ~ ~0.35 ~
$function heartrobber:macro/ender_relay_close_teleport {x:$(x),z:$(z)}