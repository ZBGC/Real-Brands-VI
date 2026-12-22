# Real Brands VI v1.7.0 (740 Real Car and Gun Names + 124 Badge, Ammo, Jersey and Streetwear Textures)

![Real Brands VI](docs/banner.jpg)

![Real car and gun names](docs/preview_v170_names.png)
![Real streetwear](docs/streetwear_v160_preview.png)
![Real 3D Car Badges Preview](docs/badges_preview.png)
![Miami Sports Jerseys & Real Ammo Boxes Preview](docs/jerseys_ammo_preview.png)
![Wave 2 Miami Sports Jerseys Preview](docs/jerseys_wave2_preview.png)

**Real car, bike, boat, helicopter and gun names for GTA VI, plus real car badges, ammo boxes, Miami jerseys and streetwear. Names are shown through VISE's own text functions, so no game file and no game memory is patched.**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(517 real names on the map, logo pins and The Wharf)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(1,879 real road signs, real storefronts, gas stations and banks, 197 police and civic car decals, billboards and Florida plates)*
- [Real-Apps-VI](https://github.com/ZBGC/Real-Apps-VI) *(100% phone home screen in 10 languages + 48 native `.dgtex` icons, in-app & Miami wallpapers)*
- **Real-Brands-VI** *(this repo — 740 car and gun names + 124 `.dgtex` badges, ammo, jerseys & streetwear)*
- [Real-Florida-Overhaul](https://github.com/ZBGC/Real-Florida-Overhaul) *(All-in-One installer bundling all 4 mods)*

---

## Why This Exists (Zero `0xC0000005` Crashes)

Traditional memory-scanning `.asi` brand mods overwrite the game's localized text buffer in-place or redirect raw string pointers, which causes `0xC0000005` access violation crashes (`VCRUNTIME140.dll+0x1ca8b`) whenever a real brand name is longer than the stock name (like `Karin` → `Toyota`, `Grotti` → `Ferrari`, `Pegassi` → `Lamborghini`, `Coil` → `Tesla`, `Benefactor` → `Mercedes-Benz`, or `Vom Feuer` → `Heckler & Koch`).

**Real Brands VI** replaces that entire approach using VISE 0.9.5+'s native `vise.gameui.text_override(hash, text)` hook:
- Supports full-length UTF-8 strings up to **255 bytes** — **zero truncation, zero raw memory scans, zero crashes**.
- Every hash is verified directly against GTA VI build `1.0.2.1` text tables.
- Cleanly restores all stock labels on script unload.

---

## New in v1.7.0
- **Full vehicle names on the map and in prompts:** "Dinka Enduro" is now "Honda XL250", "Pegassi Vitello" is "Lamborghini Aventador SV", and more than 150 others.
- **Fairview Kalinga .50 is the Desert Eagle .50 AE**, with its three special versions, and 22 more guns have their real names: FN P90, MAC-11, SPAS-12, FN FAL, Mini-14, M1A and others.
- **37 corrected names.** The older list had some guesses. These were checked against published car-by-car and gun-by-gun comparisons: the Sultan is a Lexus IS, the Aleutian is an Expedition, the Moreland 850 is a Remington 870.

A few cars have no agreed real version (Moocher, Trotter, Iota, Aphid, Golfer and some others). They get the real maker and keep the game's model name.

## Categories
All of these can be switched on or off in `scripts\lib\real_brands_vi_config.luau`. `vehicle_names` holds the full names on the map. `vehicle_info_names` adds the same names to the vehicle information pages (192 more); it is off by default because VISE shares a fixed number of names between all your mods. If you run few other mods, set it to `true`.

### 1. Vehicle Manufacturers — `car_makes = true` (45 Brands · 45 Primary HUD Hashes)
Rebrands **every vehicle HUD & shop manufacturer name** in the game:
- **Exotics & Sports:** Grotti → **Ferrari**, Pegassi → **Lamborghini**, Pfister → **Porsche**, Progen → **McLaren**, Truffade → **Bugatti**, Granforma → **Pagani**, Overflod → **Koenigsegg**, Dewbauchee → **Aston Martin**, Lampadati → **Maserati**, Ocelot → **Jaguar**
- **Luxury & Euro:** Benefactor → **Mercedes-Benz**, Ubermacht → **BMW**, Obey → **Audi**, Buckingham → **Rolls-Royce**, Enus / Ascot → **Bentley**, Gallivanter → **Land Rover**, Vulcar → **Volvo**, BF → **Volkswagen**, Weeny → **MINI**
- **American:** Vapid → **Ford**, Declasse / Invetero → **Chevrolet**, Bravado → **Dodge**, Albany → **Cadillac**, Dundreary → **Lincoln**, Willard → **Buick**, Imponte → **Pontiac**, Schyster → **Chrysler**, Canis → **Jeep**, Mammoth → **Hummer**, Coil → **Tesla**, Hijak → **Fisker**
- **Japanese & Korean:** Karin → **Toyota**, Annis → **Nissan**, Dinka / Zirconium → **Honda**, Emperor → **Lexus**, Fathom → **Infiniti**, Maibatsu → **Mitsubishi**, Bollokan → **Hyundai**, Cheval → **Holden**
- **Motorcycles:** Western → **Harley-Davidson**, Nagasaki → **Kawasaki**, Shitzu → **Suzuki**, Principe → **Ducati**

### 2. Vehicle models: `car_models_iconic`, `car_models_expanded` and `vehicle_names`
Short names while driving (Camry, Charger, Mustang, Urus, 911, SF90 Stradale, Expedition, F-150 Raptor and more) and full names on the map (Honda XL250, '90 Nissan Skyline GT-R, '65 Buick Riviera, '72 Chevrolet El Camino and more).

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
4. Launch GTA VI. `vise.log` shows a `[RealBrandsVI] v1.7.0` line with 740 labels.

---

## Uninstall
Double-click **`Uninstall.bat`**.

---

## License
MIT License — see [LICENSE](LICENSE). Real-world vehicle and firearm trademarks belong to their respective owners; for non-commercial offline single-player immersion only.
