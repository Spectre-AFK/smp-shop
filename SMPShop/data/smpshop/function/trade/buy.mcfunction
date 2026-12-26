# Order matters: check everything, deliver, and only then charge.
# Results are reset here as well as inside the helper, so a helper that fails to load means "refused".
scoreboard players set #valid smpshop.tmp 0
function smpshop:trade/totals
execute unless score #valid smpshop.tmp matches 1 run return run function smpshop:trade/misconfigured
scoreboard players set #stack smpshop.tmp 0
execute store result score #stack smpshop.tmp run data get storage smpshop:work item.stack
execute unless score #stack smpshop.tmp matches 1..99 run return run function smpshop:trade/misconfigured

# 1. Enough plain emeralds?
scoreboard players set #have smpshop.tmp 0
function smpshop:trade/count_emeralds
execute if score #have smpshop.tmp < #pay smpshop.tmp run return run function smpshop:trade/refuse_emeralds

# 2. Enough empty slots? need = total / stack, rounded up. Part-filled stacks are ignored on purpose.
scoreboard players operation #need smpshop.tmp = #total smpshop.tmp
scoreboard players operation #need smpshop.tmp += #stack smpshop.tmp
scoreboard players remove #need smpshop.tmp 1
scoreboard players operation #need smpshop.tmp /= #stack smpshop.tmp
scoreboard players set #free smpshop.tmp 0
function smpshop:trade/free_slots
execute if score #free smpshop.tmp < #need smpshop.tmp run return run function smpshop:trade/refuse_slots

# 3. Deliver. #ok stays 0 if the item ID in the config is wrong.
scoreboard players set #ok smpshop.tmp 0
function smpshop:trade/give with storage smpshop:work trade
execute unless score #ok smpshop.tmp matches 1 run return run function smpshop:trade/misconfigured

# 4. Charge.
function smpshop:trade/charge with storage smpshop:work trade
function smpshop:ui/bought with storage smpshop:work trade
