scoreboard players set #any smpshop.tmp 0
execute if data storage smpshop:catalog categories[0] if data storage smpshop:catalog buy[0] run scoreboard players set #any smpshop.tmp 1
execute if data storage smpshop:catalog categories[0] if data storage smpshop:catalog sell[0] run scoreboard players set #any smpshop.tmp 1
execute if score #any smpshop.tmp matches 0 run return run tellraw @s {"text":"Shop has no items - ask the owner to check config.mcfunction","color":"red"}

function smpshop:ui/home
data modify storage smpshop:work list set from storage smpshop:catalog categories
function smpshop:menu/home_loop
