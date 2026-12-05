scoreboard players add @s[advancements={heartrobber:ate_honeylike=true,heartrobber:ate_molasses=false}] heartrobber_ate_honey 1
advancement revoke @s only heartrobber:ate_honeylike
advancement revoke @s only heartrobber:ate_molasses
scoreboard players add @s[advancements={heartrobber:ate_cookielike=true,heartrobber:ate_chocolate=false}] heartrobber_ate_cookie 1
advancement revoke @s only heartrobber:ate_cookielike
advancement revoke @s only heartrobber:ate_chocolate

execute if score @s heartrobber_hammer_cobblestone matches 1.. if items entity @s weapon.mainhand *[custom_data~{"heartrobber:type":37b}] run advancement grant @s only heartrobber:story/crush_cobble
execute if score @s heartrobber_hammer_gravel matches 1.. if items entity @s weapon.mainhand *[custom_data~{"heartrobber:type":37b}] run advancement grant @s only heartrobber:story/crush_gravel

scoreboard players reset @s heartrobber_hammer_cobblestone
scoreboard players reset @s heartrobber_hammer_gravel