scoreboard players set #count smpshop.tmp 0
scoreboard players set #price smpshop.tmp 0
execute store result score #count smpshop.tmp run data get storage smpshop:work row.count
execute store result score #price smpshop.tmp run data get storage smpshop:work row.price

data modify storage smpshop:work row.unit set value "emeralds"
execute if score #price smpshop.tmp matches 1 run data modify storage smpshop:work row.unit set value "emerald"

# Totals for the x5 button.
scoreboard players operation #count smpshop.tmp *= #5 smpshop.tmp
scoreboard players operation #price smpshop.tmp *= #5 smpshop.tmp
execute store result storage smpshop:work row.count5 int 1 run scoreboard players get #count smpshop.tmp
execute store result storage smpshop:work row.price5 int 1 run scoreboard players get #price smpshop.tmp

execute if score #sell smpshop.tmp matches 0 run function smpshop:ui/row_buy with storage smpshop:work row
execute if score #sell smpshop.tmp matches 1 run function smpshop:ui/row_sell with storage smpshop:work row
