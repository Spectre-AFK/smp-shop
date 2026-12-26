# Counts plain emeralds without removing any.
scoreboard players set #have smpshop.tmp 0
execute store result score #have smpshop.tmp run clear @s minecraft:emerald[!minecraft:custom_name,!minecraft:custom_data,minecraft:enchantments={},minecraft:lore=[]] 0
