execute unless block ~ ~ ~ #heartrobber:free_break run item modify entity @s contents {type:set_damage,add:true,damage:-0.004001}
advancement grant @a[distance=..20] only heartrobber:metallurgy/drill_bit
setblock ~ ~ ~ air destroy
function heartrobber:tick/mineral_ore