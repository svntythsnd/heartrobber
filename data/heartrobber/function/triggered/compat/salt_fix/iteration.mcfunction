execute unless data storage heartrobber:temp compat.queue[0] run return 0
execute unless data storage heartrobber:temp compat.queue[0].components."minecraft:provides_trim_material".sound run function heartrobber:triggered/compat/salt_fix/process
data remove storage heartrobber:temp compat.queue[0]
function heartrobber:triggered/compat/salt_fix/iteration