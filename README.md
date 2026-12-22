# Real Brands VI v1.6.0 (282 Real Brands and Models + 124 Badge, Ammo, Jersey and Streetwear Textures)

![Real streetwear](docs/streetwear_v160_preview.png)
![Real 3D Car Badges Preview](docs/badges_preview.png)
![Miami Sports Jerseys & Real Ammo Boxes Preview](docs/jerseys_ammo_preview.png)
![Wave 2 Miami Sports Jerseys Preview](docs/jerseys_wave2_preview.png)

**Full-length, crash-free real-world vehicle makes (119 hashes), 86 real car models, 55 firearm brands/models (`282` total labels via `VISE::_SET_TEXT_LABEL`), `124` native `.dgtex` overrides (82 3D car grill/trunk badges + Chevrolet tachometer gauge cluster + 8 real firearm ammo boxes + 18 wearable Miami Heat / Miami Dolphins / Miami Marlins / Inter Miami CF / UM Hurricanes / Florida Gators jerseys & tees) for GTA VI (1.0.2.1) via VISE 0.9.5+.**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(517 real names on the map, logo pins and The Wharf)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(1,879 real road signs, 121 police and civic car decals, billboards and Florida plates)*
- [Real-Apps-VI](https://github.com/ZBGC/Real-Apps-VI) *(100% phone home screen in 10 languages + 48 native `.dgtex` icons, in-app & Miami wallpapers)*
- **Real-Brands-VI** *(this repo — 282 car/model/firearm labels + 124 `.dgtex` badges, ammo, jerseys & streetwear)*
- [Real-Florida-Overhaul](https://github.com/ZBGC/Real-Florida-Overhaul) *(All-in-One installer bundling all 4 mods)*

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

### 2. Iconic & Expanded Real Car Models — `car_models_iconic = true` + `car_models_expanded = true` (86 Models · 92 Hashes!)
- **46 Iconic Models:** Camry, '19/'07/Police Charger, Mustang/GT/Mach 1/'65, '95 F50, '96 Diablo, Crown Victoria, 911 (992)/'88, Escalade ESV, Suburban LTZ/Police, Camaro ZL1 Conv., Corvette/C8, Viper, Challenger SRT Demon, Urus, Huracan, SF90 Stradale, G-Class, AMG E63, Range Rover Sport, Cullinan, F-450 Super Duty, Explorer, Model S, Civic, M2, X5 M, RS5, A4, Taycan, Senna, Divo, Navigator L, Ram 1500/3500, Durango, 300C, H2
- **40 Expanded Models (v1.5.0):** F-150 Raptor, Bronco, Ram 2500, Tundra, Wrangler, 718 Cayman, Macan, AE86 Trueno, Impreza WRX, Eclipse, Civic Type R FK8, Firebird, Chevelle SS, F8 Tributo, California, Zerouno, GLS-Class, Dawn, Vanquish, Victor, Infiniti Q45, Seville, Suburban, Range Rover, Crew Chief 715, Rezvani Tank, Meyers Manx, Golf MK1, YZ450F, V-Rod, Express Van, Econoline, Astro Van, Caravan, NPR Box Truck, Freightliner, International, Unmarked Crown Victoria, Sienna, Falcon

### 3. Real Miami Radio (experimental, off by default)
**v1.5.1 could crash the game while loading.** The crash came right after the five radio stations were added, and stopped when only the radio script was turned off. Since v1.5.2 the radio is not installed unless you ask for it, and installing v1.5.2 turns off a copy left by v1.5.1. Your music files are kept.

To try it anyway, run this in the extracted folder: `Install.bat -IncludeRadio`. If the game crashes while loading, run `Install.bat` again to turn it off.

---

## Requirements
- GTA VI build **1.0.2.1** (story mode / offline only)
- **VISE 0.9.5 or newer** (`vise_core.dll`, `plugins\vise-luau.asi`, `plugins\vise-textures.asi`) on **VODKA**, **larp**, or **VIctory**

---

## Installation
1. Close the game.
2. If you previously installed `mods\RealBrands_BySFXenzo.asi`, **remove or rename it to `RealBrands_BySFXenzo.asi.disabled`** so it does not conflict or crash.
3. Extract the release `.zip` anywhere and double-click **`Install.bat`** (auto-detects VODKA, installs the script and all 124 `.dgtex` badges, ammo boxes, jerseys and streetwear, and verifies the `data\ttdb` junction).
   - *Want modular control?* Delete any subfolder inside `mods\textures\real-brands\` (`badges\`, `ammo\`, `jerseys\`, `streetwear\`, or any individual car brand folder).
4. Launch GTA VI. `vise.log` shows a `[RealBrandsVI] v1.6.0` line with 282 labels.

---

## Uninstall
Double-click **`Uninstall.bat`**.

---

## License
MIT License — see [LICENSE](LICENSE). Real-world vehicle and firearm trademarks belong to their respective owners; for non-commercial offline single-player immersion only.
