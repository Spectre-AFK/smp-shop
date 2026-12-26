$execute if score #sell smpshop.tmp matches 0 run data modify storage smpshop:work list append from storage smpshop:catalog buy[{cat:$(c)}]
$execute if score #sell smpshop.tmp matches 1 run data modify storage smpshop:work list append from storage smpshop:catalog sell[{cat:$(c)}]
