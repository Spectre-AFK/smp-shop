# Order matters: count, remove, and pay only if the full amount was removed.
# #ok stays 0 if the item ID in the config is wrong.
scoreboard players set #have smpshop.tmp 0
scoreboard players set #ok smpshop.tmp 0
function smpshop:trade/count with storage smpshop:work trade
execute unless score #ok smpshop.tmp matches 1 run return run function smpshop:trade/misconfigured

# Sell all: every full lot held. With less than one lot, fall through as one lot so it is refused below.
execute if score #q smpshop.tmp matches 3 run scoreboard players operation #lots smpshop.tmp = #have smpshop.tmp
execute if score #q smpshop.tmp matches 3 run scoreboard players operation #lots smpshop.tmp /= #count smpshop.tmp
execute if score #lots smpshop.tmp matches ..0 run scoreboard players set #lots smpshop.tmp 1

# Results are reset here as well as inside the helper, so a helper that fails to load means "refused".
scoreboard players set #valid smpshop.tmp 0
function smpshop:trade/totals
execute unless score #valid smpshop.tmp matches 1 run return run function smpshop:trade/misconfigured
execute if score #have smpshop.tmp < #total smpshop.tmp run return run function smpshop:trade/refuse_items

scoreboard players set #removed smpshop.tmp 0
function smpshop:trade/take with storage smpshop:work trade
execute unless score #removed smpshop.tmp = #total smpshop.tmp run return run function smpshop:trade/take_failed

scoreboard players set #dropped smpshop.tmp 0
function smpshop:trade/payout with storage smpshop:work trade
function smpshop:ui/sold with storage smpshop:work trade
execute if score #dropped smpshop.tmp matches 1.. run function smpshop:trade/dropped
