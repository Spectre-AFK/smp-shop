# =====================================================================
#  SMP SHOP CATALOGUE - this is the only file you need to edit.
#  Save it, then run /reload in the game (or "reload" in the console).
#
#  CATEGORY fields
#    c      category number, 1 to 9
#    name   text shown in the menu
#
#  ITEM fields
#    n      permanent item number, 100 to 999. Every item in this file,
#           bought or sold, needs its own. Never give an old number to a
#           different item: old chat buttons would then trade the new one.
#    cat    category number the item is listed under
#    id     Minecraft item ID, with nothing added after it
#    name   text shown in the menu
#    count  how many items are in one lot
#    price  whole emeralds for one lot (no decimals)
#    stack  BUY items only: how many of this item fit in one slot
#           (64 for most, 16 for ender pearls, 1 for tools)
#
#  RULES
#    - Names must not contain double quotes, backslashes or dollar signs.
#    - Never list emeralds or emerald blocks.
#    - Selling to the shop must always pay less than buying from it.
#    - One mistake in this file stops the WHOLE file from loading, and the
#      shop shows as empty. The game log names the broken line.
#    - Run tools/check.ps1 after editing: it finds mistakes and price loops.
# =====================================================================

data modify storage smpshop:catalog categories set value []
data modify storage smpshop:catalog buy set value []
data modify storage smpshop:catalog sell set value []

# ---------- Categories ----------
data modify storage smpshop:catalog categories append value {c:1,name:"Building"}
data modify storage smpshop:catalog categories append value {c:2,name:"Farming & Food"}
data modify storage smpshop:catalog categories append value {c:3,name:"Resources"}
data modify storage smpshop:catalog categories append value {c:4,name:"Mob Drops & Rare"}

# ==================== PLAYERS BUY (players pay emeralds) ====================

# Building
data modify storage smpshop:catalog buy append value {n:101,cat:1,id:"minecraft:stone",name:"Stone",count:16,price:1,stack:64}
data modify storage smpshop:catalog buy append value {n:102,cat:1,id:"minecraft:deepslate",name:"Deepslate",count:16,price:1,stack:64}
data modify storage smpshop:catalog buy append value {n:103,cat:1,id:"minecraft:bricks",name:"Bricks",count:16,price:2,stack:64}
data modify storage smpshop:catalog buy append value {n:104,cat:1,id:"minecraft:glass",name:"Glass",count:8,price:3,stack:64}
data modify storage smpshop:catalog buy append value {n:105,cat:1,id:"minecraft:white_wool",name:"White Wool",count:16,price:2,stack:64}
data modify storage smpshop:catalog buy append value {n:106,cat:1,id:"minecraft:quartz_block",name:"Block of Quartz",count:8,price:4,stack:64}
data modify storage smpshop:catalog buy append value {n:107,cat:1,id:"minecraft:glowstone",name:"Glowstone",count:4,price:4,stack:64}
data modify storage smpshop:catalog buy append value {n:108,cat:1,id:"minecraft:sea_lantern",name:"Sea Lantern",count:4,price:4,stack:64}
data modify storage smpshop:catalog buy append value {n:109,cat:1,id:"minecraft:obsidian",name:"Obsidian",count:4,price:4,stack:64}

# Farming & Food
data modify storage smpshop:catalog buy append value {n:201,cat:2,id:"minecraft:oak_sapling",name:"Oak Sapling",count:2,price:1,stack:64}
data modify storage smpshop:catalog buy append value {n:202,cat:2,id:"minecraft:cherry_sapling",name:"Cherry Sapling",count:2,price:2,stack:64}
data modify storage smpshop:catalog buy append value {n:203,cat:2,id:"minecraft:wheat_seeds",name:"Wheat Seeds",count:16,price:1,stack:64}
data modify storage smpshop:catalog buy append value {n:204,cat:2,id:"minecraft:sugar_cane",name:"Sugar Cane",count:8,price:1,stack:64}
data modify storage smpshop:catalog buy append value {n:205,cat:2,id:"minecraft:nether_wart",name:"Nether Wart",count:8,price:1,stack:64}
data modify storage smpshop:catalog buy append value {n:206,cat:2,id:"minecraft:bone_meal",name:"Bone Meal",count:16,price:2,stack:64}
data modify storage smpshop:catalog buy append value {n:207,cat:2,id:"minecraft:bread",name:"Bread",count:6,price:2,stack:64}
data modify storage smpshop:catalog buy append value {n:208,cat:2,id:"minecraft:cooked_beef",name:"Steak",count:8,price:3,stack:64}
data modify storage smpshop:catalog buy append value {n:209,cat:2,id:"minecraft:golden_carrot",name:"Golden Carrot",count:8,price:10,stack:64}

# Resources
data modify storage smpshop:catalog buy append value {n:301,cat:3,id:"minecraft:coal",name:"Coal",count:16,price:3,stack:64}
data modify storage smpshop:catalog buy append value {n:302,cat:3,id:"minecraft:iron_ingot",name:"Iron Ingot",count:4,price:3,stack:64}
data modify storage smpshop:catalog buy append value {n:303,cat:3,id:"minecraft:gold_ingot",name:"Gold Ingot",count:4,price:4,stack:64}
data modify storage smpshop:catalog buy append value {n:304,cat:3,id:"minecraft:copper_ingot",name:"Copper Ingot",count:16,price:2,stack:64}
data modify storage smpshop:catalog buy append value {n:305,cat:3,id:"minecraft:redstone",name:"Redstone Dust",count:16,price:4,stack:64}
data modify storage smpshop:catalog buy append value {n:306,cat:3,id:"minecraft:lapis_lazuli",name:"Lapis Lazuli",count:16,price:4,stack:64}
data modify storage smpshop:catalog buy append value {n:307,cat:3,id:"minecraft:quartz",name:"Nether Quartz",count:16,price:4,stack:64}
data modify storage smpshop:catalog buy append value {n:308,cat:3,id:"minecraft:diamond",name:"Diamond",count:1,price:16,stack:64}

# Mob Drops & Rare
data modify storage smpshop:catalog buy append value {n:401,cat:4,id:"minecraft:leather",name:"Leather",count:4,price:2,stack:64}
data modify storage smpshop:catalog buy append value {n:402,cat:4,id:"minecraft:gunpowder",name:"Gunpowder",count:8,price:3,stack:64}
data modify storage smpshop:catalog buy append value {n:403,cat:4,id:"minecraft:slime_ball",name:"Slimeball",count:4,price:3,stack:64}
data modify storage smpshop:catalog buy append value {n:404,cat:4,id:"minecraft:ender_pearl",name:"Ender Pearl",count:4,price:20,stack:16}
data modify storage smpshop:catalog buy append value {n:405,cat:4,id:"minecraft:blaze_rod",name:"Blaze Rod",count:2,price:8,stack:64}
data modify storage smpshop:catalog buy append value {n:406,cat:4,id:"minecraft:experience_bottle",name:"Bottle o' Enchanting",count:4,price:12,stack:64}
data modify storage smpshop:catalog buy append value {n:407,cat:4,id:"minecraft:name_tag",name:"Name Tag",count:1,price:20,stack:64}
data modify storage smpshop:catalog buy append value {n:408,cat:4,id:"minecraft:shulker_shell",name:"Shulker Shell",count:1,price:32,stack:64}

# ==================== PLAYERS SELL (players receive emeralds) ====================

# Building
data modify storage smpshop:catalog sell append value {n:501,cat:1,id:"minecraft:cobblestone",name:"Cobblestone",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:502,cat:1,id:"minecraft:cobbled_deepslate",name:"Cobbled Deepslate",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:503,cat:1,id:"minecraft:sand",name:"Sand",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:504,cat:1,id:"minecraft:oak_log",name:"Oak Log",count:32,price:1}

# Farming & Food
data modify storage smpshop:catalog sell append value {n:601,cat:2,id:"minecraft:wheat",name:"Wheat",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:602,cat:2,id:"minecraft:carrot",name:"Carrot",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:603,cat:2,id:"minecraft:potato",name:"Potato",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:604,cat:2,id:"minecraft:beetroot",name:"Beetroot",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:605,cat:2,id:"minecraft:sugar_cane",name:"Sugar Cane",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:606,cat:2,id:"minecraft:pumpkin",name:"Pumpkin",count:16,price:1}
data modify storage smpshop:catalog sell append value {n:607,cat:2,id:"minecraft:melon",name:"Melon",count:16,price:1}
data modify storage smpshop:catalog sell append value {n:608,cat:2,id:"minecraft:cactus",name:"Cactus",count:64,price:1}

# Resources
data modify storage smpshop:catalog sell append value {n:701,cat:3,id:"minecraft:coal",name:"Coal",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:702,cat:3,id:"minecraft:iron_ingot",name:"Iron Ingot",count:8,price:1}
data modify storage smpshop:catalog sell append value {n:703,cat:3,id:"minecraft:gold_ingot",name:"Gold Ingot",count:6,price:1}
data modify storage smpshop:catalog sell append value {n:704,cat:3,id:"minecraft:copper_ingot",name:"Copper Ingot",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:705,cat:3,id:"minecraft:redstone",name:"Redstone Dust",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:706,cat:3,id:"minecraft:lapis_lazuli",name:"Lapis Lazuli",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:707,cat:3,id:"minecraft:quartz",name:"Nether Quartz",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:708,cat:3,id:"minecraft:amethyst_shard",name:"Amethyst Shard",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:709,cat:3,id:"minecraft:diamond",name:"Diamond",count:1,price:2}

# Mob Drops & Rare
data modify storage smpshop:catalog sell append value {n:801,cat:4,id:"minecraft:rotten_flesh",name:"Rotten Flesh",count:64,price:1}
data modify storage smpshop:catalog sell append value {n:802,cat:4,id:"minecraft:bone",name:"Bone",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:803,cat:4,id:"minecraft:string",name:"String",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:804,cat:4,id:"minecraft:gunpowder",name:"Gunpowder",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:805,cat:4,id:"minecraft:leather",name:"Leather",count:16,price:1}
data modify storage smpshop:catalog sell append value {n:806,cat:4,id:"minecraft:feather",name:"Feather",count:48,price:1}
data modify storage smpshop:catalog sell append value {n:807,cat:4,id:"minecraft:slime_ball",name:"Slimeball",count:32,price:1}
data modify storage smpshop:catalog sell append value {n:808,cat:4,id:"minecraft:ender_pearl",name:"Ender Pearl",count:16,price:1}
data modify storage smpshop:catalog sell append value {n:809,cat:4,id:"minecraft:blaze_rod",name:"Blaze Rod",count:8,price:1}
