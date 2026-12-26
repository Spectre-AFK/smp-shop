# Runs on server start and on /reload.
scoreboard objectives add shop trigger
scoreboard objectives add smpshop.tmp dummy
scoreboard players set #5 smpshop.tmp 5
scoreboard players set #10 smpshop.tmp 10

# Clear leftovers from an earlier session.
data remove storage smpshop:work args
data remove storage smpshop:work cat
data remove storage smpshop:work list
data remove storage smpshop:work row
data remove storage smpshop:work item
data remove storage smpshop:work trade

# Empty the catalogue BEFORE loading it: a broken config then gives an empty shop, not old prices.
data modify storage smpshop:catalog categories set value []
data modify storage smpshop:catalog buy set value []
data modify storage smpshop:catalog sell set value []
function smpshop:config
