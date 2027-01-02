# Changelog

## [1.16.3] - 2027-01-02
- **Ranchero:** the FORD letters on the tailgate were far too large and shiny. They are as small as the game's own letters now.
- **Products from a distance:** Bacardi, Dr Pepper, Fanta, Goya, Cheez-It and Hershey's keep their real name when you step back.
- **VISE:** please use 1.2.2 or newer. 1.3.0 works as well, and it is the one you need for CNF 2.0.

## [1.16.2] - 2026-12-31
- **Car badges:** the stars on the Mercedes S-Class (Schafter S) sit where they belong, front and back, and no longer sink into the body. The Lincoln and Chevrolet badges are placed better as well.
- **VISE:** please use 1.2.2 or newer.

## [1.16.1] - 2026-12-30
- **Car badges no longer flicker:** on the Porsche Macan and a few other cars the letters could flash quickly. Every changed car part now has exactly the size the game expects.
- **Real badges on four more cars:** Range Rover, Range Rover Sport, Porsche 718 Cayman (Vanessa's car) and Chrysler 300C. The Mercedes G-Class now has the star at the back too, and the Ram trucks are cleaner.
- **Old names no longer come back from a distance:** nine cars still had the game's letters on their far copy, for example VAPID on Jason's Ranchero.
- **Air Jordan 1 in custom colors:** the old raised mark now takes the color of the side panel, so only the swoosh stands out.
- **Installer in Chinese:** the installer window has a language menu now (English and Simplified Chinese). Made by [Coalmeow](https://github.com/Coalmeow), thank you!
- **Please update VISE to 1.2.2.** It fixes the loading of new models in Tequila Native, so signs and car badges should show up there too.

## [1.16.0] - 2026-12-29
- **Please update VISE to 1.2.1 or newer.** It fixes far buildings that turn black, and it should also help with signs and car badges that stay white. The installer tells you when your version is older.
- **Car names in Simplified Chinese:** when the game runs in Simplified Chinese, 342 car and motorcycle names are shown in Chinese, for example 丰田 凯美瑞 and 福特 野马. Made by [Coalmeow](https://github.com/Coalmeow), thank you! To keep English names, set `Config.language = "en"` in `scripts/lib/user_real_brands_vi.luau`.
- **Men's Air Jordan 1 and two more men's pairs:** they use pictures that the game does not expect on them, so they could stay blank or blurry. With VISE 1.2.1 or newer the game is told to load those pictures together with the shoe.

## [1.15.1] - 2026-12-28
- **Air Jordan 1 in the shops:** the black and yellow pair on display carries the swoosh and NIKE on the tongue.
- **Old badges no longer show through:** VAPID behind FORD on the Ranchero, PFISTER behind PORSCHE on the Macan, and rings and plates of the old logos on Toyota and Lexus.
- **Steering wheels:** 17 cars had a hole behind the logo. It is closed. Four logos that looked crumpled are gone, the cover is plain there.
- **Jaguar XE SV:** the badge had a hole in the middle and mirrored letters. Both are fixed.
- **Clothes:** the game's old prints were still pressed into the cloth under 55 of our prints, for example ERIS under NIKE. They are gone, and ten more prints are no longer cut to the shape of the old logo.
- **Optional radio stations:** their own pictures on the radio wheel are off now, because the game could crash while drawing them. The stations work without them.
- **The installer** tells you when your VISE is older than 1.1.0, which can leave far buildings black and signs white, and when your launcher also has a Native version, where VISE cannot load signs, badges and pictures yet.

## [1.15.0] - 2026-12-27
- **Randy's phone album:** the 18 car cards show the real cars with their real logos, for example Porsche 718 Cayman, Ferrari SF90 Stradale, Bugatti Divo and Dodge Viper. Idea, card list and texture keys by [retsamekohC](https://github.com/retsamekohC), thank you!
- **Randy's WANTED board:** all 22 names on the whiteboard are the real cars, in his handwriting and in the same places. The names match the ones in the menus and on the map. Also by the plan of [retsamekohC](https://github.com/retsamekohC).
- **Nike shoes:** the Air Jordan 1 High in the shop display and in red, white and black carries a clean swoosh. The white and black Dunk Low has smooth swooshes and NIKE on the sole, the heel and the insole.
- **Cars:** EXPLORER instead of MONTAGNE on the hood of the Ford Explorer, also on both extra hoods. The Italdesign Zerouno has its own badge and ITALDESIGN on the back, instead of a Lamborghini shield on top of the old badge, also on the steering wheel and the extra hoods.
- **190 pictures are sharper.** Red, orange and yellow edges were blocky, most of all from a distance: Coca-Cola, Pepsi, Budweiser, Beck's, Lay's, Campbell's and many more.
- **The installer** tells you when LARP 0.9 cannot see VISE, and when the launcher is on drive G:, where car badges, signs and shoes cannot load.

## [1.14.0] - 2026-12-26
- **Porsche Macan (`astron`) Rear Lettering Fix:** fixed mirrored `PORSCHE` trunk badge on `astron_hi.zft` and `astron_mid.zft` so it reads `P O R S C H E` left-to-right cleanly beneath `Macan`.
- **Basic Nike Dunk Low & Basic Sneaker Fixes (13 New Textures):**
  - Replaced the Basic white/black **Nike Dunk Low** diffuse (`62a00ee89d0209f6`) with clean black Nike Swooshes aligned 1:1 with the relief map and `NIKE` insole/tongue/heel tags (eliminating the leftover Eris chevron under the Swoosh normal map).
  - Updated 2 Custom Dunk Low (`057`) tongue/heel tags (`ERIS` -> `NIKE`), 4 Basic `033` High Top Strap masks, and 6 Basic/Custom `059` Low Runner masks.
- **Synced Script Headers:** updated header comments, `VERSION` string, and `vise.mod.json` to `1.14.0`.

## [1.13.0] - 2026-12-26
- **Custom Nike Sneakers Overhaul (28 New Textures):** replaced every remaining Eris chevron across Customs RGB tint masks, custom relief maps, custom diffuses, and the 1024px **Air Jordan 1 High Customs PlayStation** store display pedestal (`057` Nike Dunk Low Customs, `050` Air Jordan 1 High Customs, `033` High Top Strap Customs, `031`/`062`, and `059` Nike low runner).
- **9 VISE v1.0.0 Numeric `0x<hash64>.zdd` Male Sneaker Remaps:** replaced legacy named male sneaker `.zdd`s with VISE v1.0.0 numeric hash remaps (`base`, `+hi`, `+lo`) for `mr1_050_mid`, `mr1_062_low`, and `mr1_059_low`, with automatic cleanup of old named `.zdd`s in `Install.bat`.
- **Synced Script Headers:** updated header comments and `VERSION` strings to `1.13.0`.

## [1.12.1] - 2026-12-26
- **RAM 1500/3500 & Dodge Charger 3D Badge Fixes:** removed overlapping `BISON` grille backing meshes on `bison1800` & `bison3800` (`_hi`/`_mid`) so `RAM` sits cleanly on the grille, and lifted the Dodge Charger (`buffalo`) trunk & front Ramhead crests `+5 mm` in front of the backing plate.
- **Persistent User Overrides & Installer Car Toggles:** added optional `scripts/lib/user_real_brands_vi.luau` support (never overwritten by updates) plus collapsible **Customize parts** & **Skip vehicle make/model names** checkboxes inside `Install.bat` so players running another car overhaul pack never have to re-delete files on updates.
- **Synced Script Headers:** updated header comments and `VERSION` strings to `1.12.1`.

## [1.12.0] - 2026-12-26
- **VISE v1.0.0 4,096-Slot Upgrade:** updated installer to configure `text_label_max_overrides = 4096` and `text_label_store_kib = 2048` in `vise.ini`, and expanded `CLOTHES_IN_STORES` from `65` to `400` so every streetwear, sneaker, gym, and sports jersey store label loads cleanly without truncation.
- **One-folder VISE Manager support:** added schema-valid `vise.mod.json` (`vise.mod.v1`) so standalone users can install via either `Install.bat` or VISE v1.0.0's `packages/` manager.

## [1.11.2] - 2026-12-25
- **16 more vehicle brand badges & decals:** replaced unmodded emblems and plaques with **UPS** (`Go Loco`), **RAM** red-ring circle crest, flattened **Dodge Charger** normal map (removing `BRAVADO BUFFALO` embossing), **Jeep** Gladiator tailgate, **Cadillac** crest, **Toyota**, **Lincoln** (×2), **Pontiac** (×2), **By Chevrolet** interior plaque, **GMC 3500 HD**, **GMC BearCat** SWAT truck, **Suzuki**, **Lamborghini** (`Zorrusso`), and **Ducati Scrambler** tank emblem.
- **Real gym athletic apparel:** added **Equinox**, **Crunch Fitness**, and **Planet Fitness** gym tees, tanks, and crop top labels alongside the Miami sports gear collection.
- **Freed native text-label slots & texture cleanup:** shifted overflow clothing labels to VISE's unlimited runtime text table, freeing 55 native `VISE::_SET_TEXT_LABEL` slots for multi-mod load orders, and removed a duplicate Corvette C8 badge `.dgtex` conflict.

## [1.11.1] - 2026-12-25
- **8 more cars with 3D badges + 95 bone-table fixes:** Corvette C8 crossed flags and rear `CORVETTE`, Lincoln Navigator compass star and `LINCOLN`, Dodge Stratus shield and `DODGE`, Nissan Skyline GT-R badges and `NISSAN`, Ford Bronco starter truck `FORD` grille and steering wheel oval, Ford Ranchero `FORD` tailgate, Toyota RAV4 front emblem lifted cleanly behind its grille cover, and Honda Civic Type R rear `HONDA` and `CIVIC` lettering. Rebuilt missing cluster bone tables across 95 car files so badges stay attached in motion.
- **Ford F-250 Super Duty and Honda XL250 badges:** replaced tailgate/fender relief maps on Sandking trucks with `F-250` / `SUPER DUTY` and swapped the Enduro dirt-bike tank emblem to Honda.
- **DoorDash, Sprite, and Miami Heat billboard truck:** DoorDash scooter delivery boxes and food bags, Sprite truck ads and `OBEY YOUR THIRST` slogan, and Miami Heat #34 billboard truck.
- **Cleaner Nike sneakers and jerseys:** completely flattened residual Eris relief ridges across all 7 shoe models and shelf display shoes, flattened leftover embossed text on hanging Dolphins football jerseys, and added 12 missing Nike and Miami sports shop prompts (`Miami Heat Jersey`, `Miami Dolphins Jersey`, `Miami Marlins Jersey`, `Nike Heat Merch`, and matching gear).

## [1.11.0] - 2026-12-24
- **Men's Nike Dunks and high tops** carry the swoosh on the side now, like the women's pairs.
- **Car badges in the right light:** 1,498 badge parts on 110 car files reflect the sun from the same side as the rest of the car.
- **Shop prompts and menu headings** use the real clothing and shoe names, not only the lists.
- **Louis Vuitton windows** at Sawgrass Mills with the colorful monogram and a new bag advert.
- **The installer finds Tequila** as well as VODKA, and the folder it is started from.

## [1.10.0] - 2026-12-24
- **Nike on the shoes themselves:** the pointed mark on the side is gone. Air Force 1, Air Jordan 1 and Air Max shapes carry the real swoosh, in the colors each pair already had, with NIKE on soles, straps and heels. The sneaker on the shop shelves is done too. A few men's and children's pairs still have the old mark, because their pictures cannot be replaced yet.
- **Soft drinks:** Coca-Cola, Diet Coke, Sprite, Fanta, Pepsi, Dr Pepper, Monster, Red Bull, Gatorade, Inca Kola, A&W, Evian and Tropicana on cans, bottles and packs.
- **Vending machines:** Coca-Cola, Sprite and Evian machines with the right buttons, and snack machines filled with real snacks. The soda fountain and the parasols match.
- **Beer and spirits:** Budweiser, Coors Light, Corona, Heineken, Guinness, Beck's, Peroni, Red Stripe, Sapporo, Presidente, Jack Daniel's, Bacardi and Absolut, on bottles, cans, packs, coasters and signs.
- **Snacks and groceries:** Lay's, Cheetos, Cheez-It, Tostitos, Hershey's, Snickers, Reese's, Campbell's, Heinz and Goya.
- **Cigarettes:** Marlboro, Camel and Lucky Strike, in the packs, the shop displays and the machine.
- **Fast-food cups** of Burger King, Taco Bell, Popeyes, Arby's, Checkers and Pollo Tropical, and Big Gulp at 7-Eleven.
- **Shop names:** the two big sodas are called Coca-Cola and Sprite in the stores.

## [1.9.2] - 2026-12-24
- **80 stickers on cars, vans, trucks and boats** with the real brands: Honda, Toyota, Nissan, Mitsubishi, Chevrolet, Dodge, Cadillac, Buick, Lexus, Subaru, Audi, Volkswagen, Bugatti, Koenigsegg, Lamborghini, Maserati, Aston Martin, Ducati, Kawasaki, Suzuki, Harley-Davidson, Sprite, Walgreens, Starbucks, GEICO, AmeriGas, USPS, FPL, Hilton and Miami Seaquarium.
- **Tour buses** say Big Bus Miami Tours.
- **Clothes on the hangers:** Miami Heat, Dolphins, Marlins, Inter Miami, Lakers, Dodgers and New York instead of the made-up teams, and Adidas prints on the Adidas shirts.
- **Food bags** of Burger King, Taco Bell, Arby's and Checkers.
- **Toyota Sienna:** the badge on the back sat over an open hole. The hole is closed.
- **Buick:** the old maker's name is gone from the back of the Skylark, the Reatta and the Regal.

## [1.9.1] - 2026-12-24
- **Fix: metal shards on cars.** The badges of the Ram pickups, some Mercedes, the Cadillac Escalade and Seville, the Dodge Charger and others could tear apart into long shards. Every badge now carries the data that ties it to its part of the car, as in the game's own files. All 104 car files are rebuilt and compared with the game's.
- **Fix: missing names with VISE 0.9.9.** That version counts every clothing name twice, so 228 map names of Real South Florida found no place. The clothing names now go in last, and all names fit again.
- **Fix: scrambled parts** in two car files (Karin Sultan and Albany Primo).
- **Clothing prints take a quarter of the space.** VISE loads at most 1,024 MB of pictures for all mods together. 366 prints are now 512 pixels wide, as many of the game's own. The jerseys keep their full size.
- **New installer:** one window with Install, Update and Uninstall.

## [1.9.0] - 2026-12-23
- **Audi rings on the Audis:** the RS3, A7 and RS5 wear the four rings on the nose, the tail and the steering wheel, instead of four chevrons.
- **Porsche:** the crest now fills its badge on every Porsche, with matching relief, and the Macan says Macan and PORSCHE on the back.
- **Chevrolet bow tie** on the Impala, and the **Jaguar leaper** on the grille of the XE SV, which was an empty disc.
- **114 wheel caps with 33 real makers:** Audi, BMW, Volkswagen, Mercedes-Benz, Porsche, Ferrari, Lamborghini, Bentley, Land Rover, Jaguar, Mini, Tesla, Toyota, Lexus, Honda, Nissan, Infiniti, Hyundai, Mitsubishi, Suzuki, Ford, Chevrolet, Dodge, Ram, Jeep, Buick, Cadillac, Chrysler and more.
- **More than 260 prints on the clothes** redone from the official logos: Nike, Adidas, the Heat, the Dolphins and the Marlins, Lacoste, The North Face, Supreme, Wrangler, Mitchell & Ness and others, on shirts, shorts, caps, shoe tongues and boxes.
- **Fix:** long metal spikes on some pickups and Mercedes. The new badges had more corners than the game's own parts. All 94 car files are rebuilt so that no part has more than the original.
- Clothes by Ferragamo now match the signs of the shops.

## [1.8.3] - 2026-12-23
- **Real Toyota badge on the Karin cars:** the official Toyota emblem and TOYOTA lettering on the RAV4, Camry, Tundra, Aristo, AE86, Hilux and Sienna, on the nose, the tail and the steering wheel, in place of the "K".
- **Real Volkswagen badge on the Jetta** in place of "BF".
- **The Ford oval is now real in relief too:** 17 engravings redone, so "Vapid" no longer shows through the blue oval on the Expedition, F-150, Explorer, Mustang, Bronco, Transit and the others.
- **This season's Miami Heat jerseys:** the official City Edition script with Antetokounmpo 7 and Adebayo 13, on black, white and pink, with matching shorts.
- **The official Marlins "Retrowave" jersey:** the real MIAMI lettering, fitted across the buttons, so the odd "a" is gone.
- **Clothes on hangers and mannequins** in the Nike store show the Heat, Dolphins and Marlins as well.
- **110 more clothing names:** nothing in the shops is called Eris any more, and team, city and brand names match the prints.
- **Fix:** close-up badges could flicker or vanish on some cars. All 94 car files have been made again.
- 358 textures and 31 cars with new badges in total.

## [1.8.2] - 2026-12-23
- **Real Ram badge on the Dodge and Ram trucks:** the real shield with the ram's head on the grille, tailgate, hood and steering wheel, in place of the bull. Its raised shape is real too, so the bull no longer shows through.
- **Real lettering in chrome:** RAM 1500, RAM 2500, RAM 3500, HEMI, CHARGER, DURANGO, DODGE and TRADESMAN on the doors, hoods and tailgates.
- Seven models: Ram 1500, the 1995 Ram 1500, Ram 2500, Ram 3500, '07 Charger, Durango and the '79 Tradesman van.
- 331 textures and 23 cars with new badges in total.

## [1.8.1] - 2026-12-22
- **Fix: one car file was damaged.** The medium-distance Honda Civic (`blista2_mid`) of v1.8.0 had one broken part. Please update.
- **Real Cadillac badges:** the official crest, V-Series badge, wreath and script on the Escalade, CTS-V, Fleetwood Brougham and Seville, in place of the drawn ones. The old Albany relief no longer shows through.
- **Lexus IS 300:** the Lexus emblem, LEXUS and IS 300 lettering in place of Emperor Sultan.
- **Tesla Model S:** the Tesla T, TESLA and MODEL S lettering in place of Coil Raiden.
- **Jaguar XE SV:** the leaper and Jaguar lettering on the grille, the trunk and the steering wheel in place of Ocelot.
- **Lamborghini Urus:** the Lamborghini script and the real Urus badge on the sides. The white patch is gone.
- **Official Chevrolet, Buick and Audi marks** in place of the drawn ones.
- 325 textures and 16 cars with new badges in total.

## [1.8.0] - 2026-12-22
- **Real brands on the clothes:** 122 new prints and 305 item and shop names, including Nike, Adidas, Versace, Gucci, Louis Vuitton, Ferragamo, Chanel, Tommy Hilfiger, Timberland, Nautica, FUBU, Supreme and Rolex.
- **Real team jerseys:** 81 new textures for the Heat, Dolphins and Marlins with NBA, NFL and Nike marks.
- **Mercedes-Benz stars** on five cars and **Honda badges** on three, as 3D parts.
- **Fix:** small broken blocks in some pictures.
- New switch `clothes_and_shops` in the settings file.
- The installer adds and removes the new `mods\stream\real-brands-cars` folder.

## [1.7.0] - 2026-12-22
- **Full vehicle names on the map and in prompts** ("Dinka Enduro" is now "Honda XL250"): 382 names.
- **Desert Eagle .50 AE** for the Fairview Kalinga .50 and its special versions, and real names for 22 more guns.
- Corrected 37 older names after checking them against published comparisons, for example Sultan (Lexus IS 300), Aleutian (Expedition), '95 Cheetah (F512 M), Moreland 850 (Remington 870) and Nipper (Bersa Thunder 380).
- New option `vehicle_info_names` for the vehicle information pages, off by default.

## [1.6.0] - 2026-12-22
- **15 clothing textures:** Supreme, Nike, Adidas, Louis Vuitton, Gucci, Salvatore Ferragamo, Versace, Florida tees and Miami Marlins fabric. 124 textures in total.

## [1.5.2] - 2026-12-22
- **Fix: crash while loading.** Real Miami Radio, bundled since v1.5.1, is now off by default. On game build 1.0.2.1 the game crashed about a second after the five stations were added, and loaded normally with only the radio turned off.
- Installing this version turns off a radio script left by v1.5.1 and keeps your music files.
- The radio is still included in `optional\real-miami-radio\` and can be installed with `Install.bat -IncludeRadio`.

## [1.5.1] - 2026-12-22
- **Bundled Real Miami Radio Stations Right Inside Real Brands VI:**
  - Adds **5 iconic Miami radio stations** onto GTA VI's native radio wheel via `vise.gameui.radio.station_add` + `tile_set`: **Power 96 (96.5 FM)**, **Y100 Miami (100.7 FM)**, **99 JAMZ (99.1 FM)**, **El Zol 106.7 FM**, and **Miami Vice 80s FM (88.4 FM)** with official logo tiles, built-in FM station-ID bumpers, and drop-in `.wav` music folders (`Sync-Radio-Tracks.bat`).
  - Zero extra text-override slots and zero `picture_bind` slots used!

## [1.5.0] - 2026-12-22
- **+40 Extra Verified Real Car Models (`282` Total Crash-Free Labels!) + Wave 2 Miami Sports Jersey Collection (`109` Total Native `.dgtex` Overrides!):**
  - **40 Extra Verified GTA VI 1.0.2.1 Car Models (`car_models_expanded = true`, 45 hashes):** *F-150 Raptor, Bronco, Ram 2500, Tundra, Wrangler, 718 Cayman, Macan, AE86 Trueno, Impreza WRX, Eclipse, Civic Type R FK8, Firebird, Chevelle SS, F8 Tributo, California, Zerouno, GLS-Class, Dawn, Vanquish, Victor, Infiniti Q45, Seville, Suburban, Range Rover, Crew Chief 715, Rezvani Tank, Meyers Manx, Golf MK1, YZ450F, V-Rod, Express Van, Econoline, Astro Van, Caravan, NPR Box Truck, Freightliner, International, Unmarked Crown Victoria, Sienna, Falcon*.
  - **10 New Wearable Wave 2 Miami Sports Jerseys & Tees (`mods\textures\real-brands\jerseys\`):** **Miami Marlins** jersey chest/sleeves + baseball crest, **Miami Dolphins** official jersey wordmark & NFL jock tag, **Miami Heat** basketball shorts flame + basketball graphic tee, **Inter Miami CF #10 Messi** kit decals + heron medallion tee, **University of Miami ("The U" — Miami Hurricanes)** tee, **Harley-Davidson Miami FL** biker jacket, and **I DON'T FOLLOW Instagram** tee!
  - Native texture replacement ensures sports jerseys stay strictly in athletic/arena stores & sports NPCs (zero non-athletic clothing store clutter!).

## [1.4.0] - 2026-12-21
- **Zero-Overflow Dual-Store Architecture — Full 237-Label Mode Unlocked by Default!**
  - Switched text overrides to VISE's dedicated **`VISE::_SET_TEXT_LABEL`** store (with automatic seamless fallback to `vise.gameui.text_override`) and updated `Install.ps1` to automatically configure `text_label_max_overrides = 1024` and `text_label_store_kib = 1024` in `vise.ini`.
  - Enabled **Full Mode (`Config.compact_hud_only = false`)** by default — unlocking **ALL 45 Car Makes (all 119 HUD + mod-shop hashes!) + ALL 46 Iconic Real Car Models + ALL 10 Firearm Makes + ALL 45 Firearm Models = `237` labels simultaneously** alongside the entire Real Florida Overhaul while leaving **100%** of the shared 512-slot `vise.gameui.text_override` pool free for other mods!

## [1.3.0] - 2026-12-21
- **Mega `.dgtex` Expansion (+17 new overrides — 99 `.dgtex` total, 0 Extra VISE Text Slots!):**
  - **`badges/` (+1 new — 83 total):** **Chevrolet Tachometer Gauge Cluster** (`0xBE13FA1ED9B9E90D`, replacing `DECLASSE` right on the instrument cluster!).
  - **`ammo/` (NEW — 8 real firearm ammo boxes in `ttdb_weapons_0_1.ttpf`):** **Remington UMC 9mm**, **Remington Express 12ga**, **Federal American Eagle 5.56**, **Federal 9mm Luger**, **Winchester USA 9mm**, **Hornady Match .308 Win**, **CCI Mini-Mag .22 LR**, and **Miami, FL Custom Firearms Case Label**.
  - **`jerseys/` (NEW — 8 wearable Miami sports jerseys, Florida tees & Rolex watch in `data\ttdb\peds\decorations_0_3..3_3.ttpf`):** **Miami Heat Champions Basketball Jersey**, **Miami Heat Vice Nights #34 Giannis Antetokounmpo**, **Miami Heat Official Crest**, **Miami Dolphins Official Chest & Sleeve Logos**, **Miami Sunset Palm Tee**, **Florida Gators Official Tee**, and **Rolex Daytona Luxury Watch Dial** — worn by both Jason/Lucia and Miami NPCs!
- Updated `Install.ps1` to copy all modular texture folders (`badges\`, `ammo\`, `jerseys\`).

## [1.2.0] - 2026-12-21
- **NEW Real 3D Car Grill, Hood & Trunk Badges Add-On (`82` original `.dgtex` overrides across 16 brands — uses `0` VISE text slots!):**
  - Replaces physical in-game vehicle badges in `ttdb_vehicles.ttpf` non-destructively via `vise-textures.asi` (`mods\textures\real-brands\badges\<brand>\`):
    - **Ford** (23), **Dodge/Ram** (11), **Chevrolet & Corvette** (8), **Cadillac** (6), **Lamborghini** (5), **Porsche** (4), **Mitsubishi** (4), **Buick** (4), **Ferrari** (3), **Honda** (3), **BMW & BMW M** (2), **Toyota** (2), **Land Rover** (2), **Audi R8**, **Jaguar**, **Kawasaki**, **Ducati**, **Hummer**.
  - Updated `Install.ps1` / `Uninstall.ps1` to install/remove `mods\textures\real-brands\badges\` and auto-configure the VODKA `data\ttdb` junction.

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
