<p align="center">
  <img src="assets/banner.svg" alt="SMP Shop: a server shop datapack for Minecraft Java" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Minecraft_Java-1.21--1.21.11_%7C_26.1--26.4.1-2ea44f" alt="Minecraft Java 1.21 to 1.21.11 and 26.1 to 26.4.1">
  <img src="https://img.shields.io/badge/type-datapack-17a673" alt="Datapack">
  <img src="https://img.shields.io/badge/mods_or_plugins-none-555" alt="No mods or plugins needed">
</p>

Players type `/trigger shop` and click to buy items with emeralds or sell items for emeralds. No operator rights, mods or plugins needed.

**[Download the latest release](../../releases/latest)** · [Change prices](docs/CONFIGURATION.md) · [Testing](docs/TESTING.md)

> [!IMPORTANT]
> **AI disclaimer:** this datapack was made with AI. The code, artwork and documentation were generated with Claude, an AI assistant by Anthropic. Review it and back up your world before using it on a live server.

## What it does

- **Clickable chat menu** with four categories: Building, Farming & Food, Resources, and Mob Drops & Rare.
- **34 items to buy and 30 to sell**, paid in real emeralds from the player's inventory.
- **Safe trades.** The shop checks emeralds and space before it charges, and never takes renamed or enchanted items.
- **One file to edit** for every item and price.
- **Price checker** that catches typos and common free-emerald loops.

<p align="center">
  <img src="assets/menu.svg" alt="Illustration of the shop menu in chat, with Buy and Buy x5 buttons" width="680">
  <br><sub>Illustration of the chat menu, not a screenshot.</sub>
</p>

## Install

1. Download `SMPShop.zip` from the [latest release](../../releases/latest). Do not unzip it.
2. Put it in your world's `datapacks` folder.
3. Run `/reload` as an operator, or restart the server.
4. Run `/datapack list` and check that `SMPShop` is enabled.

**New singleplayer world:** go to Create New World > More > Data Packs, drag the zip onto the screen, and move it to Selected.

To edit prices easily, install the `SMPShop` folder from this repository instead of the zip. Do not install both.

> [!NOTE]
> This pack has passed file checks and a simulator, but has no full in-game test on record yet. Try it on a copy of your world first, using the [test list](docs/TESTING.md).

## Use

| Click | What happens |
|---|---|
| **Buy** / **Buy x5** | Buys one or five lots |
| **Sell** / **Sell x5** | Sells one or five lots |
| **Sell all** | Sells every full lot you carry |

Hover over a button to see the exact amount and total. Items and prices are explained in [Change items and prices](docs/CONFIGURATION.md).

## Good to know

- **Plain items only.** Renamed or enchanted items, and items with lore or custom data, are never taken. The same goes for emeralds.
- **Buying needs empty slots.** Space in part-filled stacks does not count. Without enough empty slots, the purchase is refused and nothing is charged.
- **Selling with a full inventory** drops the emeralds that do not fit at the player's feet, with a warning. Only that player can pick them up, but they can still despawn or burn.
- **Offhand items count** when selling and paying.
- **Creative, spectator and dead players** can open the menu but cannot trade.
- **Extra chat line.** Minecraft shows its own "Triggered [shop]" message after each click.
- **Conflicts.** Another datapack that already uses a scoreboard objective named `shop` will clash with this one.
- **Economy.** The prices are a starting point. Large automatic farms can still earn a lot, and villager discounts (cured villagers, Hero of the Village) can make some shop goods worth reselling. Wandering traders may also pay 1 emerald for a water bottle, which can be made from cheaper shop glass, but only a few times per trader. On 26.1 and later, players can craft name tags from paper and a metal nugget, so you may want to lower the shop price of 20 there.
- **Possible upgrade.** From 1.21.6 Minecraft has pop-up dialog windows. This pack uses chat so that it works the same on every supported version.

## Troubleshooting

| Problem | Likely cause |
|---|---|
| `/trigger shop` is unknown or not allowed | The pack is not enabled. Check `/datapack list`, then `/reload`. If it still fails, another pack may own the `shop` objective. |
| "Shop has no items" | `config.mcfunction` has a mistake, so none of it loaded. The server log names the line, or run the checker. |
| "This item is misconfigured" | The item number shown has a wrong ID or a missing value in the config. |
| An item is missing from its list | Its line lacks a field, or `cat` is wrong. |
| Menu text appears but buttons do nothing | Check that the server is on 1.21 to 1.21.11 or 26.1 to 26.4.1. |
| Every purchase says you need empty slots, even with an empty inventory | The slot check did not load on this version. Look for `free_slots` in the server log and report it. |

## Uninstall

1. Run `/function smpshop:uninstall` as an operator.
2. Run `/datapack disable "file/SMPShop"` (or `"file/SMPShop.zip"`), then delete the pack.

## License

[MIT](LICENSE). Not an official Minecraft product, and not approved by or associated with Mojang or Microsoft.
