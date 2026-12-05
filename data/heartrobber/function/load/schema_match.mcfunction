$execute unless score maj heartrobber_version matches $(maj).. run return run function heartrobber:load/$(maj).$(min).$(patch)
$execute unless score maj heartrobber_version matches $(maj) run return 0
$execute unless score min heartrobber_version matches $(min).. run return run function heartrobber:load/$(maj).$(min).$(patch)
$execute if score min heartrobber_version matches $(min) if score patch heartrobber_version matches 0.. unless score patch heartrobber_version matches $(patch).. run function heartrobber:load/$(maj).$(min).$(patch)