# If the macro line below cannot be parsed, the game skips this whole file and #ok stays 0.
scoreboard players set #ok smpshop.tmp 1
$execute store result score #have smpshop.tmp run clear @s $(id)[!minecraft:custom_name,!minecraft:custom_data,minecraft:enchantments={},minecraft:lore=[]] 0
