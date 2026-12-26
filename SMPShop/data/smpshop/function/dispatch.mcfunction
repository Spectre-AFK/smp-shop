# Runs as one player. 1 = home, 10c = buy list, 20c = sell list, 1nnnq = buy, 2nnnq = sell.
scoreboard players operation #v smpshop.tmp = @s shop
scoreboard players set @s shop 0

# Scratch data is shared by all players, so wipe it before every request.
data remove storage smpshop:work args
data remove storage smpshop:work cat
data remove storage smpshop:work list
data remove storage smpshop:work row
data remove storage smpshop:work item
data remove storage smpshop:work trade

execute if score #v smpshop.tmp matches 1 run return run function smpshop:menu/home
execute if score #v smpshop.tmp matches 101..109 run return run function smpshop:menu/category
execute if score #v smpshop.tmp matches 201..209 run return run function smpshop:menu/category
execute if score #v smpshop.tmp matches 11001..19999 run return run function smpshop:trade/split
execute if score #v smpshop.tmp matches 21001..29999 run return run function smpshop:trade/split
function smpshop:invalid
