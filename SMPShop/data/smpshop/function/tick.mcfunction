execute as @a[scores={shop=1..}] run function smpshop:dispatch
execute as @a[scores={shop=..-1}] run function smpshop:dispatch
# Every tick, for everyone: "/trigger shop set 0" would otherwise lock that player out for good.
scoreboard players enable @a shop
