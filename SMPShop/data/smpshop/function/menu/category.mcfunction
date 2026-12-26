# 101-109 = buy list, 201-209 = sell list.
scoreboard players set #sell smpshop.tmp 0
execute if score #v smpshop.tmp matches 201..209 run scoreboard players set #sell smpshop.tmp 1
scoreboard players operation #c smpshop.tmp = #v smpshop.tmp
execute if score #sell smpshop.tmp matches 0 run scoreboard players remove #c smpshop.tmp 100
execute if score #sell smpshop.tmp matches 1 run scoreboard players remove #c smpshop.tmp 200

data modify storage smpshop:work args set value {}
execute store result storage smpshop:work args.c int 1 run scoreboard players get #c smpshop.tmp
function smpshop:menu/find_category with storage smpshop:work args
execute unless data storage smpshop:work cat run return run function smpshop:invalid

# "o" is the first digit of the other list's trigger value.
execute if score #sell smpshop.tmp matches 0 run data modify storage smpshop:work cat merge value {this:"Buy",other:"Sell",o:2}
execute if score #sell smpshop.tmp matches 1 run data modify storage smpshop:work cat merge value {this:"Sell",other:"Buy",o:1}
function smpshop:ui/header with storage smpshop:work cat

data modify storage smpshop:work list set value []
function smpshop:menu/list with storage smpshop:work args
execute unless data storage smpshop:work list[0] run tellraw @s {"text":" Nothing here.","color":"gray"}
execute if data storage smpshop:work list[0] run function smpshop:menu/loop
function smpshop:ui/footer with storage smpshop:work cat
