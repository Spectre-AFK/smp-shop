$execute if score #sell smpshop.tmp matches 0 run data modify storage smpshop:work item set from storage smpshop:catalog buy[{n:$(n)}]
$execute if score #sell smpshop.tmp matches 1 run data modify storage smpshop:work item set from storage smpshop:catalog sell[{n:$(n)}]
