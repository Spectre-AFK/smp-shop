# Items (#total) and emeralds (#pay) for #lots lots. #valid becomes 1 only if both are usable.
scoreboard players set #valid smpshop.tmp 0
scoreboard players operation #total smpshop.tmp = #count smpshop.tmp
scoreboard players operation #total smpshop.tmp *= #lots smpshop.tmp
scoreboard players operation #pay smpshop.tmp = #price smpshop.tmp
scoreboard players operation #pay smpshop.tmp *= #lots smpshop.tmp
# 6400 emeralds is the most /give can hand over in one go.
execute if score #total smpshop.tmp matches 1.. if score #pay smpshop.tmp matches 1..6400 run scoreboard players set #valid smpshop.tmp 1

execute store result storage smpshop:work trade.total int 1 run scoreboard players get #total smpshop.tmp
execute store result storage smpshop:work trade.pay int 1 run scoreboard players get #pay smpshop.tmp
execute store result storage smpshop:work trade.v int 1 run scoreboard players get #v smpshop.tmp
data modify storage smpshop:work trade.unit set value "emeralds"
execute if score #pay smpshop.tmp matches 1 run data modify storage smpshop:work trade.unit set value "emerald"
