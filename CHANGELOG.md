# Changelog

## [1.0.1] - 2026-12-21
- **Compact HUD Slot Optimization (-74 global VISE slots saved!):** Default `car_makes` now overrides the 45 primary vehicle HUD `joaat` hashes (`116` total slots with all 55 firearms), while moving the 74 secondary mod-shop/livery duplicates into opt-in `car_makes_extra = false`. Frees massive headroom so **Real-South-Florida v1.2.0** (302 slots) + **Real-Apps-VI** (60) + **Real-Brands-VI** (116) all run together at `478 / 512` slots!

## [1.0.0] - 2026-12-21
- Initial release for GTA VI 1.0.2.1 + VISE 0.9.5+ (`vise-luau.asi`).
- Crash-free replacement for memory-scanning brand ASIs using native `vise.gameui.text_override`.
- **190 default verified label overrides** (safely coexists with `Real-South-Florida` + `Real-Apps-VI` under VISE's 512 global slot limit):
  - `car_makes` (45 vehicle manufacturers / 119 hashes)
  - `weapon_makes` (10 firearm manufacturers / 20 hashes)
  - `weapon_models` (45 real firearm models / 51 hashes)
- Opt-in `car_models_iconic` category (46 iconic car models / 47 hashes) configurable in `scripts\lib\real_brands_vi_config.luau`.
- One-click `Install.bat` and `Uninstall.bat` for VODKA / VISE runners.
