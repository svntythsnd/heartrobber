scoreboard players add @s heartrobber_health 1
execute at @s run playsound heartrobber:item.heart.absorb player @a ~ ~ ~ 1 0.2
advancement revoke @s only heartrobber:heart_consumed
function heartrobber:triggered/health_set