# Real Brands VI v1.5.1 (282 Crash-Free Brands/Models + 109 `.dgtex` Badges/Ammo/Jerseys + 5 Real Miami Radio Stations!)

![Real 3D Car Badges Preview](docs/badges_preview.png)
![Miami Sports Jerseys & Real Ammo Boxes Preview](docs/jerseys_ammo_preview.png)
![Wave 2 Miami Sports Jerseys Preview](docs/jerseys_wave2_preview.png)
![Real Miami Radio Stations Preview](docs/radio_preview.png)

**Full-length, crash-free real-world vehicle makes (119 hashes), 86 real car models, 55 firearm brands/models (`282` total labels via `VISE::_SET_TEXT_LABEL`), `109` native `.dgtex` overrides (82 3D car grill/trunk badges + Chevrolet tachometer gauge cluster + 8 real firearm ammo boxes + 18 wearable Miami Heat / Miami Dolphins / Miami Marlins / Inter Miami CF / UM Hurricanes / Florida Gators jerseys & tees), AND 5 native Miami radio wheel stations (Power 96, Y100 Miami, 99 JAMZ, El Zol 106.7, Miami Vice 80s FM) for GTA VI (1.0.2.1) via VISE 0.9.5+.**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(312 crash-free places/roads in 10 languages + 10 native `.dgtex` map blips)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(98 original 3D world signage, Florida plates, police seals & Metrorail `.dgtex` overrides)*
- [Real-Apps-VI](https://github.com/ZBGC/Real-Apps-VI) *(100% phone home screen in 10 languages + 48 native `.dgtex` icons, in-app & Miami wallpapers)*
- **Real-Brands-VI** *(this repo — 282 car/model/firearm labels + 109 `.dgtex` badges, ammo & Miami sports jerseys + 5 Real Miami Radio stations)*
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

### 3. Real Miami Radio (Bundled in v1.5.1 — 5 Native Miami Radio Stations!)
- Registers **Power 96 (96.5 FM)**, **Y100 Miami (100.7 FM)**, **99 JAMZ (99.1 FM)**, **El Zol 106.7 FM**, and **Miami Vice 80s FM (88.4 FM)** right onto GTA VI's native radio wheel (`0` text slots, `0` `picture_bind` slots!).
- Drop your own `.wav` tracks (or `.mp3`/`.ogg`/`.flac` with `ffmpeg`) into `<VODKA>\scripts\real_miami_radio\stations\<station>\` and double-click **`Sync-Radio-Tracks.bat`**!

### 3. Firearm Manufacturers — `weapon_makes = true` (10 Brands · 20 Hashes)
- Klose → **Glock** · Girardi → **Beretta** · Duke → **Colt** · Vom Feuer → **Heckler & Koch** · Kozlov → **Kalashnikov** · Hawk & Little → **Smith & Wesson** · Fortune & Son → **Mossberg** · Shrewsbury → **Remington** · Scorpio → **Taurus** · Zhang Wu → **Norinco**

### 4. Real Firearm Models — `weapon_models = true` (31 Core Weapon-Wheel Models · 37 Hashes)
- **Pistols & Revolvers:** Glock 17, Glock 17 MOS, Beretta 92FS, Beretta M9A3, Colt 1911, Colt Python .357, Smith & Wesson .38 / Model 29, Taurus 856 .38 / Raging Bull, Axon Taser
- **SMGs & Rifles:** HK MP5, HK MP5K, HK G36, Zastava M92, Norinco Type 79, Colt M4A1 5.56, AK-47, AK-74M, Smith & Wesson M&P15
- **Shotguns & Snipers:** Mossberg 500, Mossberg 590, Mossberg Patriot, Remington 870, Remington 870 Sawed-Off, Remington 700, Remington MSR, Beretta 1301, Beretta A300, Beretta 686, Saiga-12

### 5. Real 3D Car Grill, Hood, Trunk Badges & Gauge Cluster — `mods\textures\real-brands\badges\` (83 `.dgtex` Overrides · 0 Text Slots!)
Non-destructive `vise-textures.asi` overrides replacing physical 3D vehicle manufacturer emblems across **18 real-world brands** PLUS the **Chevrolet Tachometer Gauge Cluster** (`0xBE13FA1ED9B9E90D`, replacing `DECLASSE` right on the dashboard!):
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

### 6. Real Firearm Ammo Boxes — `mods\textures\real-brands\ammo\` (8 `.dgtex` Overrides · 0 Text Slots!)
Replaces stock fictional ammo box & gun-case textures in `ttdb_weapons_0_1.ttpf`:
- **Remington UMC 9mm** (`0x5E355A6440D81B89`) · **Remington Express 12ga Shotgun** (`0x35497BAB665A3B42`)
- **Federal American Eagle 5.56 Rifle** (`0x2CF6F4B55EF8223D`) · **Federal 9mm Luger Pistol** (`0x09E4ED48C7499B10`)
- **Winchester USA 9mm SMG** (`0x97EB514BCB5E9594`) · **Hornady Match .308 Win Sniper** (`0x958994EF8471D448`)
- **CCI Mini-Mag .22 LR** (`0x2919A8C63CEC9E70`) · **Miami, FL Custom Firearms Case Label** (`0xC4821F7BB6525957`)

### 7. Wearable Miami Sports Jerseys, Florida Tees & Luxury Watch — `mods\textures\real-brands\jerseys\` (8 `.dgtex` Overrides · 0 Text Slots!)
Overrides ped clothing decoration textures in `data\ttdb\peds\decorations_0_3..3_3.ttpf` so **both Jason/Lucia and Miami NPCs** rock real Miami sports gear:
- **Miami Heat Champions Basketball Jersey** (`0x8826B0131CE3F90B`) · **Miami Heat Vice Nights #34 Giannis Antetokounmpo** (`0x003165320BACA570`) · **Miami Heat Official Crest** (`0x0AB5A8BB6FA862C8`)
- **Miami Dolphins Aqua Script Jersey** (`0x07CE8EB5DC776EC0`) · **Miami Dolphins Jersey Sleeves** (`0x0F235148F339109D`)
- **Miami Sunset Palm Graphic Tee** (`0xF51C779CA38D09B1`) · **Florida Gators Graphic Tee** (`0x090A9B8C81CD33DC`)
- **Rolex Daytona Luxury Watch Dial** (`0x2D2F4268C549B8A8`)

---

## Requirements
- GTA VI build **1.0.2.1** (story mode / offline only)
- **VISE 0.9.5 or newer** (`vise_core.dll`, `plugins\vise-luau.asi`, `plugins\vise-textures.asi`) on **VODKA**, **larp**, or **VIctory**

---

## Installation
1. Close the game.
2. If you previously installed `mods\RealBrands_BySFXenzo.asi`, **remove or rename it to `RealBrands_BySFXenzo.asi.disabled`** so it does not conflict or crash.
3. Extract the release `.zip` anywhere and double-click **`Install.bat`** (auto-detects VODKA, installs both Luau scripts and all 99 `.dgtex` badges, ammo boxes & Miami jerseys, and verifies the `data\ttdb` junction).
   - *Want modular control?* Delete any subfolder inside `mods\textures\real-brands\` (`badges\`, `ammo\`, `jerseys\`, or any individual car brand folder).
4. Launch GTA VI — verify `[RealBrandsVI] v1.3.0 (compact HUD mode) loaded: 149 brand/model label(s) overridden (0 failed)` in `vise.log`.

---

## Uninstall
Double-click **`Uninstall.bat`**, or delete `scripts\real_brands_vi.luau` and `scripts\lib\real_brands_vi_config.luau`.

---

## License
MIT License — see [LICENSE](LICENSE). Real-world vehicle and firearm trademarks belong to their respective owners; for non-commercial offline single-player immersion only.
