# Siege Weapons: Inventory Crafting

Unofficial addon for [Siege Weapons](https://modrinth.com/mod/siegeweapons) by talhanation (Minecraft Forge 1.20.1).

Catapults and ballistae built at the Siege Table no longer spawn as entities next to the table. They appear as placeable items resting on top of the table instead, ready to pick up, store in chests and set up later.

## Requirements

- Minecraft 1.20.1 with Forge 47.x
- Siege Weapons 0.2.x (required, not included)

## Install

Download the `.jar` from the Releases page and put it into your `mods` folder (on a server: the server's `mods` folder).

## How it works

The addon contains no Java code. It is a data pack (mcfunction files) packaged as a no-code Forge mod (`lowcodefml`):

- Every tick, newly spawned `siegeweapons:catapult` and `siegeweapons:ballista` entities are checked once.
- If an entity sits exactly in the center above a `siegeweapons:siege_table_block`, it came from the Siege Table. It is removed and replaced by the matching placeable item (`siegeweapons:catapult_item` / `siegeweapons:ballista_item`), floating exactly on the table surface without gravity, invulnerable and without despawn timer.
- If the table is removed, gravity is switched back on and the item falls normally.

Recipes, material costs and build times are not touched. The items stack to 1 (defined by Siege Weapons).

## Build the jar

The jar is just the contents of `src/`:

```
cd src
jar cf ../siegeinventorycrafting-1.1.0.jar META-INF pack.mcmeta data
```

## Reporting issues

Please use the issue tracker of this repository. Do not report problems with this addon to the Siege Weapons author.

## Notes

- Not affiliated with or endorsed by talhanation. Siege Weapons is not included.
- Created with AI assistance (Claude by Anthropic).
- Licensed under the MIT License (see `LICENSE`).

[Modrinth Mod here](https://modrinth.com/mod/siege-items)
