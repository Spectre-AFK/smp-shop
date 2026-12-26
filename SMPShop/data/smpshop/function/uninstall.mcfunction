# Removes everything this pack stored in the world. Run by an operator: /function smpshop:uninstall
scoreboard objectives remove shop
scoreboard objectives remove smpshop.tmp
data remove storage smpshop:catalog categories
data remove storage smpshop:catalog buy
data remove storage smpshop:catalog sell
data remove storage smpshop:work args
data remove storage smpshop:work cat
data remove storage smpshop:work list
data remove storage smpshop:work row
data remove storage smpshop:work item
data remove storage smpshop:work trade
tellraw @s {"text":"SMP Shop data removed. Now disable the pack with /datapack disable, or delete it from the datapacks folder. If the pack is still enabled at the next /reload or restart, the shop comes back.","color":"yellow"}
