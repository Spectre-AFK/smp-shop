# Shared checks for buying and selling. Nothing is changed until all of them pass.

# 1. Only living survival and adventure players may trade.
execute if entity @s[gamemode=creative] run return run function smpshop:trade/refuse_mode
execute if entity @s[gamemode=spectator] run return run function smpshop:trade/refuse_mode
scoreboard players set #hp smpshop.tmp 0
execute store result score #hp smpshop.tmp run data get entity @s Health 100
execute unless score #hp smpshop.tmp matches 1.. run return run function smpshop:trade/refuse_mode

# 2. Split 1nnnq / 2nnnq into item number n and quantity code q.
scoreboard players set #sell smpshop.tmp 0
execute if score #v smpshop.tmp matches 20000.. run scoreboard players set #sell smpshop.tmp 1
scoreboard players operation #n smpshop.tmp = #v smpshop.tmp
execute if score #sell smpshop.tmp matches 0 run scoreboard players remove #n smpshop.tmp 10000
execute if score #sell smpshop.tmp matches 1 run scoreboard players remove #n smpshop.tmp 20000
scoreboard players operation #q smpshop.tmp = #n smpshop.tmp
scoreboard players operation #q smpshop.tmp %= #10 smpshop.tmp
scoreboard players operation #n smpshop.tmp /= #10 smpshop.tmp
execute unless score #q smpshop.tmp matches 1..3 run return run function smpshop:invalid
execute if score #sell smpshop.tmp matches 0 if score #q smpshop.tmp matches 3 run return run function smpshop:invalid

# 3. Look the item up. "item" stays absent when the number is unknown.
data modify storage smpshop:work args set value {}
execute store result storage smpshop:work args.n int 1 run scoreboard players get #n smpshop.tmp
data remove storage smpshop:work item
function smpshop:trade/lookup with storage smpshop:work args
execute unless data storage smpshop:work item run return run function smpshop:invalid

# 4. Read it, and refuse items with missing or impossible values.
execute unless data storage smpshop:work item.id run return run function smpshop:trade/misconfigured
execute unless data storage smpshop:work item.name run return run function smpshop:trade/misconfigured
execute unless data storage smpshop:work item.cat run return run function smpshop:trade/misconfigured
scoreboard players set #count smpshop.tmp 0
scoreboard players set #price smpshop.tmp 0
execute store result score #count smpshop.tmp run data get storage smpshop:work item.count
execute store result score #price smpshop.tmp run data get storage smpshop:work item.price
execute unless score #count smpshop.tmp matches 1..2304 run return run function smpshop:trade/misconfigured
execute unless score #price smpshop.tmp matches 1..6400 run return run function smpshop:trade/misconfigured
data modify storage smpshop:work trade set value {}
data modify storage smpshop:work trade.id set from storage smpshop:work item.id
data modify storage smpshop:work trade.name set from storage smpshop:work item.name
data modify storage smpshop:work trade.cat set from storage smpshop:work item.cat

# q = 1 is one lot, q = 2 is five lots, q = 3 (sell all) is worked out in trade/sell.
scoreboard players set #lots smpshop.tmp 1
execute if score #q smpshop.tmp matches 2 run scoreboard players set #lots smpshop.tmp 5

execute if score #sell smpshop.tmp matches 0 run return run function smpshop:trade/buy
function smpshop:trade/sell
