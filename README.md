# Real Brands VI (Crash-Free VISE Luau Mod + 82 Real 3D Car Grill/Trunk Badges)

![Real 3D Car Badges Preview](docs/badges_preview.png)

**Full-length, crash-free real-world vehicle makes, 46 iconic car models, firearm brands, AND 82 original 3D car grill/hood/trunk emblem `.dgtex` overrides for GTA VI (1.0.2.1) via VISE 0.9.5+.**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(crash-free map, HUD & airport place names)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(36 original 3D world signage `.dgtex` overrides)*
- [Real-Apps-VI](https://github.com/ZBGC/Real-Apps-VI) *(in-game phone app rebrand & icons)*
- **Real-Brands-VI** *(this repo — crash-free real car makes & firearm brands)*

---

## Why This Exists (Zero `0xC0000005` Crashes)

Traditional memory-scanning `.asi` brand mods overwrite the game's localized text buffer in-place or redirect raw string pointers, which causes `0xC0000005` access violation crashes (`VCRUNTIME140.dll+0x1ca8b`) whenever a real brand name is longer than the stock name (like `Karin` → `Toyota`, `Grotti` → `Ferrari`, `Pegassi` → `Lamborghini`, `Coil` → `Tesla`, `Benefactor` → `Mercedes-Benz`, or `Vom Feuer` → `Heckler & Koch`).

**Real Brands VI** replaces that entire approach using VISE 0.9.5+'s native `vise.gameui.text_override(hash, text)` hook:
- Supports full-length UTF-8 strings up to **255 bytes** — **zero truncation, zero raw memory scans, zero crashes**.
- Every hash is verified directly against GTA VI build `1.0.2.1` text tables.
- Cleanly restores all stock labels on script unload.

---

## Included Categories (`compact_hud_only = true` — 149 Slots Default!)

**Compact HUD Mode (`Config.compact_hud_only = true`, ON by default)** uses the 1 primary HUD `joaat` hash per car make (saving 74 slots) and skips 14 redundant long-form gun shop suffixes — freeing enough global VISE slots to run **ALL 45 Car Makes + ALL 46 Iconic Real Car Models + ALL 10 Firearm Makes + ALL 31 Core Firearms simultaneously** alongside the entire **Real Florida Overhaul** (`505 / 512` suite slots)!
*(Running standalone without Real South Florida? Set `Config.compact_hud_only = false` to also enable the 74 secondary mod-shop make duplicates + 14 long-form firearm strings = 237 slots.)*

All categories can be toggled or edited in `scripts\lib\real_brands_vi_config.luau`:

### 1. Vehicle Manufacturers — `car_makes = true` (45 Brands · 45 Primary HUD Hashes)
Rebrands **every vehicle HUD & shop manufacturer name** in the game:
- **Exotics & Sports:** Grotti → **Ferrari**, Pegassi → **Lamborghini**, Pfister → **Porsche**, Progen → **McLaren**, Truffade → **Bugatti**, Granforma → **Pagani**, Overflod → **Koenigsegg**, Dewbauchee → **Aston Martin**, Lampadati → **Maserati**, Ocelot → **Jaguar**
- **Luxury & Euro:** Benefactor → **Mercedes-Benz**, Ubermacht → **BMW**, Obey → **Audi**, Buckingham → **Rolls-Royce**, Enus / Ascot → **Bentley**, Gallivanter → **Land Rover**, Vulcar → **Volvo**, BF → **Volkswagen**, Weeny → **MINI**
- **American:** Vapid → **Ford**, Declasse / Invetero → **Chevrolet**, Bravado → **Dodge**, Albany → **Cadillac**, Dundreary → **Lincoln**, Willard → **Buick**, Imponte → **Pontiac**, Schyster → **Chrysler**, Canis → **Jeep**, Mammoth → **Hummer**, Coil → **Tesla**, Hijak → **Fisker**
- **Japanese & Korean:** Karin → **Toyota**, Annis → **Nissan**, Dinka / Zirconium → **Honda**, Emperor → **Lexus**, Fathom → **Infiniti**, Maibatsu → **Mitsubishi**, Bollokan → **Hyundai**, Cheval → **Holden**
- **Motorcycles:** Western → **Harley-Davidson**, Nagasaki → **Kawasaki**, Shitzu → **Suzuki**, Principe → **Ducati**

### 2. Iconic Real Car Models — `car_models_iconic = true` (46 Models · 47 Hashes — NOW ON BY DEFAULT!)
Unlocked simultaneously with Compact HUD Mode: **Camry, '19 Charger, '07 Charger, Police Charger, Mustang, Mustang GT, Mustang Mach 1, '65 Mustang, '95 F50, '96 Diablo, Crown Victoria, '98 Crown Victoria, 911 (992), '88 911, Escalade ESV, Suburban LTZ, Police Suburban, Camaro ZL1 Convertible, Corvette, Corvette C8, Viper, Challenger SRT Demon, Urus, Huracan, SF90 Stradale, G-Class, AMG E63, Range Rover Sport, Cullinan, F-450 Super Duty, Explorer, Model S, Civic, M2, X5 M, RS5, A4, Taycan, Senna, Divo, Navigator L, Ram 1500, Ram 3500, Durango, 300C, H2**!

### 3. Firearm Manufacturers — `weapon_makes = true` (10 Brands · 20 Hashes)
- Klose → **Glock** · Girardi → **Beretta** · Duke → **Colt** · Vom Feuer → **Heckler & Koch** · Kozlov → **Kalashnikov** · Hawk & Little → **Smith & Wesson** · Fortune & Son → **Mossberg** · Shrewsbury → **Remington** · Scorpio → **Taurus** · Zhang Wu → **Norinco**

### 4. Real Firearm Models — `weapon_models = true` (31 Core Weapon-Wheel Models · 37 Hashes)
- **Pistols & Revolvers:** Glock 17, Glock 17 MOS, Beretta 92FS, Beretta M9A3, Colt 1911, Colt Python .357, Smith & Wesson .38 / Model 29, Taurus 856 .38 / Raging Bull, Axon Taser
- **SMGs & Rifles:** HK MP5, HK MP5K, HK G36, Zastava M92, Norinco Type 79, Colt M4A1 5.56, AK-47, AK-74M, Smith & Wesson M&P15
- **Shotguns & Snipers:** Mossberg 500, Mossberg 590, Mossberg Patriot, Remington 870, Remington 870 Sawed-Off, Remington 700, Remington MSR, Beretta 1301, Beretta A300, Beretta 686, Saiga-12

### 5. Real 3D Car Grill, Hood & Trunk Badges — `mods\textures\real-brands\badges\` (82 `.dgtex` Overrides · 0 Text Slots!)
Non-destructive `vise-textures.asi` overrides replacing physical 3D vehicle manufacturer emblems across **16 real-world brands** (zero `.rpf`/`.ttpf` edits, zero VISE text slots used, organized into modular per-brand folders):
- **Ford** *(23 badges — classic Blue Oval + Mustang 5.0L Supercharged, Transit, F-150, F-450 Super Duty, Bronco, Expedition, Ford Motor Company)*
- **Dodge / Ram** *(11 badges — crimson metallic Ram Head shield + Ram 2500, HEMI, ProMaster, Rebel 4x4, Dodge 4x4)*
- **Chevrolet & Corvette** *(8 badges — metallic Gold, Red SS & Blackout Bowties, K5 Blazer, S-10, Corvette C8 & classic crossed flags)*
- **Cadillac** *(6 badges — heraldic Cadillac crest, V-Series, DeVille)*
- **Lamborghini** *(5 badges — black & gold charging bull shield + Diablo, Huracan, Urus)*
- **Porsche** *(4 badges — Stuttgart gold/red/black crest + script)*
- **Mitsubishi** *(4 badges — crimson Three-Diamond emblem + wordmark)*
- **Buick** *(4 badges — Tri-Shield roundels & emblems)*
- **Ferrari** *(3 badges — Modena yellow Scuderia stallion shield + F50 & Pininfarina)*
- **Honda** *(3 badges — Type R Red H, Blackout H, Honda Civic Si)*
- **BMW** *(2 badges — classic blue/white BMW roundel + authentic BMW M tri-color stripes)*
- **Toyota** *(2 badges — chrome/black triple-oval + Toyota Crown 4.3 V8)*
- **Land Rover** *(2 badges — British Racing Green oval + Land Rover Sport)*
- **Audi** *(1 badge — chrome Four Rings + R8)* · **Jaguar** *(XE SV)* · **Kawasaki** · **Ducati** *(Panigale V4)* · **Hummer**

---

## Requirements
- GTA VI build **1.0.2.1** (story mode / offline only)
- **VISE 0.9.5 or newer** (`vise_core.dll`, `plugins\vise-luau.asi`, `plugins\vise-textures.asi`) on **VODKA**, **larp**, or **VIctory**

---

## Installation
1. Close the game.
2. If you previously installed `mods\RealBrands_BySFXenzo.asi`, **remove or rename it to `RealBrands_BySFXenzo.asi.disabled`** so it does not conflict or crash.
3. Extract the release `.zip` anywhere and double-click **`Install.bat`** (auto-detects VODKA, installs both Luau scripts and all 82 `.dgtex` car badges, and verifies the `data\ttdb` junction).
   - *Want text-only without 3D badges?* Delete `mods\textures\real-brands\badges\`, or delete any individual brand subfolder inside it.
4. Launch GTA VI — verify `[RealBrandsVI] v1.2.0 (compact HUD mode) loaded: 149 brand/model label(s) overridden (0 failed)` in `vise.log`.

---

## Uninstall
Double-click **`Uninstall.bat`**, or delete `scripts\real_brands_vi.luau` and `scripts\lib\real_brands_vi_config.luau`.

---

## License
MIT License — see [LICENSE](LICENSE). Real-world vehicle and firearm trademarks belong to their respective owners; for non-commercial offline single-player immersion only.
