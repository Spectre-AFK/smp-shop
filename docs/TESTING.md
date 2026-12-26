# Testing

**Tested without the game:** file structure, JSON, all button targets, function links, the catalogue and the price loops, using `tools/check.ps1`. During development, the shop logic was also run in a simulator, and its commands, item list and prices were compared with published game data for 1.21.1, 1.21.4, 1.21.5, 1.21.11, 26.1.2, 26.2, 26.3 and 26.4.1. Villager prices for the 1.21 versions came from the Minecraft Wiki. The versions in between were not compared one by one.

**Not tested:** loading and playing in a real Minecraft game or server.

Use a copy of your world or a test server.

Do all 12 tests on the version your server runs. If you want to support other versions too, do the quick check on one version from each group:

- 1.21 to 1.21.4
- 1.21.5 to 1.21.11
- 26.1 to 26.2
- 26.3 to 26.4.1

Quick check: `/reload` shows no errors; a player without operator rights opens a category by clicking; buy one item; try to buy with a full inventory (refused, not charged); sell one lot.

The 12 tests:

1. `/reload`: the pack is enabled and the log has no errors.
2. A player without operator rights opens the shop and clicks every category. No permission prompt appears.
3. Buy with exactly enough emeralds, then with one too few.
4. Buy with a full inventory: refused, not charged.
5. Sell one lot, five lots and all. Leftovers stay.
6. Sell a mix of plain and renamed items: the renamed ones stay.
7. Pay with a renamed emerald: refused.
8. Sell with a full inventory: the emeralds drop and can be picked up.
9. Run `/trigger shop set` with `0`, `-5`, `999999`, `19991` and `11019`: no items change, and the shop still opens afterwards.
10. Two players trade at the same moment.
11. A creative player tries to trade: refused.
12. Put a wrong item ID in the config and `/reload`: buying it charges nothing. Then change it back.
