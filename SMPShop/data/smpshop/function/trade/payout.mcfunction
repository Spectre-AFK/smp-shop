# Pays, then compares emeralds before and after to see how many did not fit.
function smpshop:trade/count_emeralds
scoreboard players operation #dropped smpshop.tmp = #have smpshop.tmp
scoreboard players operation #dropped smpshop.tmp += #pay smpshop.tmp
$give @s minecraft:emerald $(pay)
scoreboard players set #have smpshop.tmp 0
function smpshop:trade/count_emeralds
scoreboard players operation #dropped smpshop.tmp -= #have smpshop.tmp
