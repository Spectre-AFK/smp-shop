# Change items and prices

Edit only `SMPShop/data/smpshop/function/config.mcfunction`, save it, then run `/reload`. If you installed the zip, build a new one with `tools/build-zip.ps1` and replace the old one.

Example: sell 16 torches for 1 emerald in the Building category. Add this line under the other Building items that players buy:

```
data modify storage smpshop:catalog buy append value {n:110,cat:1,id:"minecraft:torch",name:"Torch",count:16,price:1,stack:64}
```

- `n` is a new number from 100 to 999 that no other item has used, bought or sold.
- `cat` is the category number. `count` is items per lot. `price` is whole emeralds per lot.
- `stack` is how many fit in one slot. Only `buy` lines have it.
- To let players sell something, use `sell append` and leave out `stack`.
- To remove an item, delete its line. Do not give its number to another item.

## Avoid price loops

If players can buy something and sell it, or something crafted from it, for more, they get unlimited emeralds.

- For the same item, the sell price must be lower than the buy price, per item.
- Check crafting both ways: ingots and blocks, bones and bone meal, sugar cane and paper, logs and sticks.
- Do not sell items for less than villagers pay for them. That is why the shop sells no logs.
- Never list emeralds or emerald blocks.

## Check your changes (Windows)

```
powershell -ExecutionPolicy Bypass -File tools\check.ps1
```

This checks the `SMPShop` folder next to `tools`, not the copy installed in your world. To check the installed copy, add its path to the end of the command:

```
powershell -ExecutionPolicy Bypass -File tools\check.ps1 -PackPath "C:\path\to\world\datapacks\SMPShop"
```

It finds typos, duplicate numbers and common price loops. It knows the usual crafting recipes and villager prices, not every one in the game. It cannot tell whether an item ID really exists. To check the folder next to `tools` and rebuild the zip from it, run `powershell -ExecutionPolicy Bypass -File tools\build-zip.ps1`.
