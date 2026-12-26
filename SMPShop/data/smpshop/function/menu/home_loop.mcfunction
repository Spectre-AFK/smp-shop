data remove storage smpshop:work row
data modify storage smpshop:work row set from storage smpshop:work list[0]
function smpshop:ui/category_button with storage smpshop:work row
data remove storage smpshop:work list[0]
execute if data storage smpshop:work list[0] run function smpshop:menu/home_loop
