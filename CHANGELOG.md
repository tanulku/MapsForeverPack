# Changelog

## 1.0.2 - Title Color, Dynamic Version & CI (2026-12-29)

### Changed & Tooling
- **Title Color (`maps-forever-pack.toc`):** Unified suffix color to Forever gold (`|cffd93a3aMaps|r |cffe7c45bForever - Dungeon Map Pack|r`).
- **Dynamic Version (`Core.lua`):** Replaced hardcoded `version = "1.0.0"` with `version = "@project-version@"`.
- Added `.luacheckrc`, `.github/workflows/ci.yml`, and updated `.pkgmeta` ignores.

## 1.0.1 - Multi-Addon Support & Hygiene (2026-12-29)

### Changed
- **OptionalDeps & Docs (`maps-forever-pack.toc`, `Core.lua`, `Data.lua`, `README.md`):** Updated `OptionalDeps` to `MapsForever, SpotForever, ArsenalForever` and refreshed descriptions to document support for all three addons.
- **Login Cleanup (`Data.lua`):** Unregisters `ADDON_LOADED`/`PLAYER_LOGIN` at `PLAYER_LOGIN` if no compatible map addon is installed.
- **Repo Hygiene:** Cleared mode-only dirty state (`core.filemode = false`, `100644`) and upgraded CI to `actions/checkout@v5`. All 13 custom hand-drawn map textures remain untouched.

## 1.0.0 - Initial release (2026-12-28)

Optional dungeon map pack for **Maps Forever** (*World of Warcraft: Forever*, `Interface: 16001`), providing custom dungeon artwork and data that register into Maps Forever automatically while installed.

### Added
- **9 Custom-Map Dungeons (13 Floors, 72 Bosses, 14 Rares):**
  - **Alcaz Prison** (2 floors)
  - **Blackmaw Hold** (2 floors)
  - **Excavation Site: Wetlands** (1 floor)
  - **Krol'dok Stronghold** (1 floor)
  - **Ruins of Lordaeron** (1 floor)
  - **The Drowned City** (2 floors)
  - **The Hall of Thanes** (1 floor)
  - **The Shaper's Terrace** (2 floors)
  - **Zul'Farrak** (1 floor)
- **World-Map Entrance Integration (`Data.lua`):** Registers 10 world-map dungeon entrance pins and dungeon metadata into Maps Forever via `MapsForever_RegisterPackDungeons`, with automatic `ADDON_LOADED` / `PLAYER_LOGIN` retry if load order varies.
- **Packaging (`.pkgmeta`, `.github/workflows/release.yml`):** Packaged as `maps-forever-pack/` for *WoW Forever* (`Interface: 16001`) via BigWigs packager workflow.
