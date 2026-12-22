# Changelog

## [1.1.0] - 2026-12-21
- **Compact HUD Mode (`Config.compact_hud_only = true`, ON by default) — Unlocks 46 Iconic Real Car Models Simultaneously!**
  - Uses the 1 primary HUD `joaat` hash per car make (`45` slots instead of `119`) and splits 14 redundant long-form gun shop-suffix descriptions into `weapon_models_long` — freeing **88 VISE slots** so **`car_models_iconic = true`** (*Camry, Charger, Mustang GT, Corvette C8, Urus, Escalade ESV, Suburban LTZ, 911 (992), G-Class, AMG E63, Model S, Huracan, SF90 Stradale, Challenger SRT Demon, Civic, M2, X5 M, RS5, Taycan, Senna, Divo, Ram 1500, Durango, 300C, H2*, etc. — **46 models / 47 hashes**) runs **ON by default** alongside all 45 car makes, 10 firearm brands, 31 core firearms (**149 slots total**), AND the entire **Real Florida Overhaul** safely under VISE's 512 global cap!
  - Set `Config.compact_hud_only = false` for full standalone mode (`237` slots including secondary mod-shop duplicates and long-form firearm strings).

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
