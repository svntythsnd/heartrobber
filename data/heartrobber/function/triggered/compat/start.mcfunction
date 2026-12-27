data modify storage heartrobber:temp compat.queue set value []
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{id:"minecraft:trial_key"}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{id:"minecraft:filled_map"}]
function heartrobber:triggered/compat/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{id:"minecraft:clock"}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{id:"minecraft:allay_spawn_egg"}]
function heartrobber:triggered/compat/fix_byte/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":6b}}}]
function heartrobber:triggered/compat/card_update/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":39b}}}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:item_model":"heartrobber:signed_tag_and_inscriber","minecraft:custom_data":{"heartrobber:type":4b}}}]
function heartrobber:triggered/compat/signature_update/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":19b,"heartrobber:sent":false}}}]
function heartrobber:triggered/compat/envelope_update/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{id:"minecraft:decorated_pot"}]
function heartrobber:triggered/compat/pot_fix/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{id:"minecraft:brewing_stand"}]
function heartrobber:triggered/compat/stand_fix/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":18b}}}]
function heartrobber:triggered/compat/envelope_fix/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":31b}}}]
function heartrobber:triggered/compat/endpoint_fix/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":42b}}}]
function heartrobber:triggered/compat/salt_fix/iteration
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":0b}}}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":1b}}}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":2b}}}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":10b}}}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":13b}}}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":32b}}}]
data modify storage heartrobber:temp compat.queue append from entity @s Inventory[{components:{"minecraft:custom_data":{"heartrobber:type":33b}}}]
function heartrobber:triggered/compat/food_sound_fix/iteration