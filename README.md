# Real Brands VI v1.11.1 (1,123 Real Car, Gun and Clothing Names + 1,124 Textures)

![Real Brands VI](docs/banner.jpg)

![Real car and gun names](docs/preview_v170_names.png)
![Real streetwear](docs/streetwear_v160_preview.png)
![Real 3D Car Badges Preview](docs/badges_preview.png)
![Miami Sports Jerseys & Real Ammo Boxes Preview](docs/jerseys_ammo_preview.png)
![Wave 2 Miami Sports Jerseys Preview](docs/jerseys_wave2_preview.png)

**Real car, bike, boat, helicopter, gun and clothing names for GTA VI, plus real car badges, ammo boxes, team jerseys and brand prints on the clothes. Names are shown through VISE's own text functions, so no game file and no game memory is patched.**

Part of the **Real Miami Suite**:
- [Real-South-Florida](https://github.com/ZBGC/Real-South-Florida) *(517 real names on the map and real logo pins)*
- [Real-Miami-Signage](https://github.com/ZBGC/Real-Miami-Signage) *(2,012 real road sign models, real storefronts, gas stations and banks, 197 police and civic car decals, billboards and Florida plates)*
- [Real-Apps-VI](https://github.com/ZBGC/Real-Apps-VI) *(all 18 phone apps with their real names and icons, plus Miami wallpapers)*
- [Real-iPhone](https://github.com/ZBGC/Real-iPhone) *(the phone as an iPhone 18 Pro, with the official apps)*
- **Real-Brands-VI** *(this repo: 1,123 names, 744 textures and 36 cars with new badges)*
- [Real-Florida-Overhaul](https://github.com/ZBGC/Real-Florida-Overhaul) *(All-in-One installer bundling all 4 mods)*

---

## Why This Exists (Zero `0xC0000005` Crashes)

Traditional memory-scanning `.asi` brand mods overwrite the game's localized text buffer in-place or redirect raw string pointers, which causes `0xC0000005` access violation crashes (`VCRUNTIME140.dll+0x1ca8b`) whenever a real brand name is longer than the stock name (like `Karin` → `Toyota`, `Grotti` → `Ferrari`, `Pegassi` → `Lamborghini`, `Coil` → `Tesla`, `Benefactor` → `Mercedes-Benz`, or `Vom Feuer` → `Heckler & Koch`).

**Real Brands VI** replaces that entire approach using VISE 0.9.5+'s native `vise.gameui.text_override(hash, text)` hook:
- Supports full-length UTF-8 strings up to **255 bytes** — **zero truncation, zero raw memory scans, zero crashes**.
- Every hash is verified directly against GTA VI build `1.0.2.1` text tables.
- Cleanly restores all stock labels on script unload.

---

## New in v1.16.3

- **Ranchero:** the FORD letters on the tailgate were far too large and shiny. They are as small as the game's own letters now.
- **Products from a distance:** Bacardi, Dr Pepper, Fanta, Goya, Cheez-It and Hershey's keep their real name when you step back.
- **VISE:** please use 1.2.2 or newer. 1.3.0 works as well, and it is the one you need for CNF 2.0.

## New in v1.16.2

- **Car badges:** the stars on the Mercedes S-Class (Schafter S) sit where they belong, front and back, and no longer sink into the body. The Lincoln and Chevrolet badges are placed better as well.
- **VISE:** please use 1.2.2 or newer.

## New in v1.16.1

- **Car badges no longer flicker:** on the Porsche Macan and a few other cars the letters could flash quickly. Every changed car part now has exactly the size the game expects.
- **Real badges on four more cars:** Range Rover, Range Rover Sport, Porsche 718 Cayman (Vanessa's car) and Chrysler 300C. The Mercedes G-Class now has the star at the back too, and the Ram trucks are cleaner.
- **Old names no longer come back from a distance:** nine cars still had the game's letters on their far copy, for example VAPID on Jason's Ranchero.
- **Air Jordan 1 in custom colors:** the old raised mark now takes the color of the side panel, so only the swoosh stands out.
- **Installer in Chinese:** the installer window has a language menu now (English and Simplified Chinese). Made by [Coalmeow](https://github.com/Coalmeow), thank you!
- **Please update VISE to 1.2.2.** It fixes the loading of new models in Tequila Native, so signs and car badges should show up there too.

## New in v1.16.0

- **Please update VISE to 1.2.1 or newer.** It fixes far buildings that turn black, and it should also help with signs and car badges that stay white. The installer tells you when your version is older.
- **Car names in Simplified Chinese:** when the game runs in Simplified Chinese, 342 car and motorcycle names are shown in Chinese, for example 丰田 凯美瑞 and 福特 野马. Made by [Coalmeow](https://github.com/Coalmeow), thank you! To keep English names, set `Config.language = "en"` in `scripts/lib/user_real_brands_vi.luau`.
- **Men's Air Jordan 1 and two more men's pairs:** they use pictures that the game does not expect on them, so they could stay blank or blurry. With VISE 1.2.1 or newer the game is told to load those pictures together with the shoe.

## New in v1.15.1

- **Air Jordan 1 in the shops:** the black and yellow pair on display carries the swoosh and NIKE on the tongue.
- **Old badges no longer show through:** VAPID behind FORD on the Ranchero, PFISTER behind PORSCHE on the Macan, and rings and plates of the old logos on Toyota and Lexus.
- **Steering wheels:** 17 cars had a hole behind the logo. It is closed. Four logos that looked crumpled are gone, the cover is plain there.
- **Jaguar XE SV:** the badge had a hole in the middle and mirrored letters. Both are fixed.
- **Clothes:** the game's old prints were still pressed into the cloth under 55 of our prints, for example ERIS under NIKE. They are gone, and ten more prints are no longer cut to the shape of the old logo.
- **Optional radio stations:** their own pictures on the radio wheel are off now, because the game could crash while drawing them. The stations work without them.
- **The installer** tells you when your VISE is older than 1.1.0, which can leave far buildings black and signs white, and when your launcher also has a Native version, where VISE cannot load signs, badges and pictures yet.

## New in v1.15.0

- **Randy's phone album:** the 18 car cards show the real cars with their real logos, for example Porsche 718 Cayman, Ferrari SF90 Stradale, Bugatti Divo and Dodge Viper. Idea, card list and texture keys by [retsamekohC](https://github.com/retsamekohC), thank you!
- **Randy's WANTED board:** all 22 names on the whiteboard are the real cars, in his handwriting and in the same places. The names match the ones in the menus and on the map. Also by the plan of [retsamekohC](https://github.com/retsamekohC).
- **Nike shoes:** the Air Jordan 1 High in the shop display and in red, white and black carries a clean swoosh. The white and black Dunk Low has smooth swooshes and NIKE on the sole, the heel and the insole.
- **Cars:** EXPLORER instead of MONTAGNE on the hood of the Ford Explorer, also on both extra hoods. The Italdesign Zerouno has its own badge and ITALDESIGN on the back, instead of a Lamborghini shield on top of the old badge, also on the steering wheel and the extra hoods.
- **190 pictures are sharper.** Red, orange and yellow edges were blocky, most of all from a distance: Coca-Cola, Pepsi, Budweiser, Beck's, Lay's, Campbell's and many more.
- **The installer** tells you when LARP 0.9 cannot see VISE, and when the launcher is on drive G:, where car badges, signs and shoes cannot load.

## New in v1.11.1

- **8 more cars with 3D badges + 95 bone-table fixes:** Corvette C8 crossed flags and rear `CORVETTE`, Lincoln Navigator compass star and `LINCOLN`, Dodge Stratus shield and `DODGE`, Nissan Skyline GT-R badges and `NISSAN`, Ford Bronco starter truck `FORD` grille and steering wheel oval, Ford Ranchero `FORD` tailgate, Toyota RAV4 front emblem lifted cleanly behind its grille cover, and Honda Civic Type R rear `HONDA` and `CIVIC` lettering. Rebuilt missing cluster bone tables across 95 car files so badges stay attached in motion.
- **Ford F-250 Super Duty and Honda XL250 badges:** replaced tailgate/fender relief maps on Sandking trucks with `F-250` / `SUPER DUTY` and swapped the Enduro dirt-bike tank emblem to Honda.
- **DoorDash, Sprite, and Miami Heat billboard truck:** DoorDash scooter delivery boxes and food bags, Sprite truck ads and `OBEY YOUR THIRST` slogan, and Miami Heat #34 billboard truck.
- **Cleaner Nike sneakers and jerseys:** completely flattened residual Eris relief ridges across all 7 shoe models and shelf display shoes, flattened leftover embossed text on hanging Dolphins football jerseys, and added 12 missing Nike and Miami sports shop prompts (`Miami Heat Jersey`, `Miami Dolphins Jersey`, `Miami Marlins Jersey`, `Nike Heat Merch`, and matching gear).

## New in v1.11.0


- **Men's Nike Dunks and high tops** carry the swoosh on the side now, like the women's pairs.
- **Car badges in the right light:** 1,498 badge parts on 110 car files reflect the sun from the same side as the rest of the car.
- **Shop prompts and menu headings** use the real clothing and shoe names, not only the lists.
- **Louis Vuitton windows** at Sawgrass Mills with the colorful monogram and a new bag advert.
- **The installer finds Tequila** as well as VODKA, and the folder it is started from.

## New in v1.10.0


- **Nike on the shoes themselves:** the pointed mark on the side is gone. Air Force 1, Air Jordan 1 and Air Max shapes carry the real swoosh, in the colors each pair already had, with NIKE on soles, straps and heels. The sneaker on the shop shelves is done too. A few men's and children's pairs still have the old mark, because their pictures cannot be replaced yet.
- **Soft drinks:** Coca-Cola, Diet Coke, Sprite, Fanta, Pepsi, Dr Pepper, Monster, Red Bull, Gatorade, Inca Kola, A&W, Evian and Tropicana on cans, bottles and packs.
- **Vending machines:** Coca-Cola, Sprite and Evian machines with the right buttons, and snack machines filled with real snacks. The soda fountain and the parasols match.
- **Beer and spirits:** Budweiser, Coors Light, Corona, Heineken, Guinness, Beck's, Peroni, Red Stripe, Sapporo, Presidente, Jack Daniel's, Bacardi and Absolut, on bottles, cans, packs, coasters and signs.
- **Snacks and groceries:** Lay's, Cheetos, Cheez-It, Tostitos, Hershey's, Snickers, Reese's, Campbell's, Heinz and Goya.
- **Cigarettes:** Marlboro, Camel and Lucky Strike, in the packs, the shop displays and the machine.
- **Fast-food cups** of Burger King, Taco Bell, Popeyes, Arby's, Checkers and Pollo Tropical, and Big Gulp at 7-Eleven.
- **Shop names:** the two big sodas are called Coca-Cola and Sprite in the stores.

## New in v1.9.2


- **80 stickers on cars, vans, trucks and boats** with the real brands: Honda, Toyota, Nissan, Mitsubishi, Chevrolet, Dodge, Cadillac, Buick, Lexus, Subaru, Audi, Volkswagen, Bugatti, Koenigsegg, Lamborghini, Maserati, Aston Martin, Ducati, Kawasaki, Suzuki, Harley-Davidson, Sprite, Walgreens, Starbucks, GEICO, AmeriGas, USPS, FPL, Hilton and Miami Seaquarium.
- **Tour buses** say Big Bus Miami Tours.
- **Clothes on the hangers:** Miami Heat, Dolphins, Marlins, Inter Miami, Lakers, Dodgers and New York instead of the made-up teams, and Adidas prints on the Adidas shirts.
- **Food bags** of Burger King, Taco Bell, Arby's and Checkers.
- **Toyota Sienna:** the badge on the back sat over an open hole. The hole is closed.
- **Buick:** the old maker's name is gone from the back of the Skylark, the Reatta and the Regal.

## New in v1.9.1


- **Fix: metal shards on cars.** The badges of the Ram pickups, some Mercedes, the Cadillac Escalade and Seville, the Dodge Charger and others could tear apart into long shards. Every badge now carries the data that ties it to its part of the car, as in the game's own files. All 104 car files are rebuilt and compared with the game's.
- **Fix: missing names with VISE 0.9.9.** That version counts every clothing name twice, so 228 map names of Real South Florida found no place. The clothing names now go in last, and all names fit again.
- **Fix: scrambled parts** in two car files (Karin Sultan and Albany Primo).
- **Clothing prints take a quarter of the space.** VISE loads at most 1,024 MB of pictures for all mods together. 366 prints are now 512 pixels wide, as many of the game's own. The jerseys keep their full size.
- **New installer:** one window with Install, Update and Uninstall.

## New in v1.9.0

![Real wheel caps](docs/preview_v190_wheel_caps.jpg)
![Real prints on the clothes](docs/preview_v190_prints.jpg)

- **Audi rings on the Audis:** the RS3, A7 and RS5 wear the four rings on the nose, the tail and the steering wheel, instead of four chevrons.
- **Porsche:** the crest now fills its badge on every Porsche, with matching relief, and the Macan says Macan and PORSCHE on the back.
- **Chevrolet bow tie** on the Impala, and the **Jaguar leaper** on the grille of the XE SV, which was an empty disc.
- **114 wheel caps with 33 real makers:** Audi, BMW, Volkswagen, Mercedes-Benz, Porsche, Ferrari, Lamborghini, Bentley, Land Rover, Jaguar, Mini, Tesla, Toyota, Lexus, Honda, Nissan, Infiniti, Hyundai, Mitsubishi, Suzuki, Ford, Chevrolet, Dodge, Ram, Jeep, Buick, Cadillac, Chrysler and more.
- **More than 260 prints on the clothes** redone from the official logos: Nike, Adidas, the Heat, the Dolphins and the Marlins, Lacoste, The North Face, Supreme, Wrangler, Mitchell & Ness and others, on shirts, shorts, caps, shoe tongues and boxes.
- **Fix:** long metal spikes on some pickups and Mercedes. The new badges had more corners than the game's own parts. All 94 car files are rebuilt so that no part has more than the original.
- Clothes by Ferragamo now match the signs of the shops.

## New in v1.8.3

- **Real Toyota badge on the Karin cars:** the official Toyota emblem and TOYOTA lettering on the RAV4, Camry, Tundra, Aristo, AE86, Hilux and Sienna, on the nose, the tail and the steering wheel, in place of the "K".
- **Real Volkswagen badge on the Jetta** in place of "BF".
- **The Ford oval is now real in relief too:** 17 engravings redone, so "Vapid" no longer shows through the blue oval on the Expedition, F-150, Explorer, Mustang, Bronco, Transit and the others.
- **This season's Miami Heat jerseys:** the official City Edition script with Antetokounmpo 7 and Adebayo 13, on black, white and pink, with matching shorts.
- **The official Marlins "Retrowave" jersey:** the real MIAMI lettering, fitted across the buttons, so the odd "a" is gone.
- **Clothes on hangers and mannequins** in the Nike store show the Heat, Dolphins and Marlins as well.
- **110 more clothing names:** nothing in the shops is called Eris any more, and team, city and brand names match the prints.
- **Fix:** close-up badges could flicker or vanish on some cars. All 94 car files have been made again.
- 358 textures and 31 cars with new badges in total.

## New in v1.8.2

- **Real Ram badge on the Dodge and Ram trucks:** the real shield with the ram's head on the grille, tailgate, hood and steering wheel, in place of the bull. Its raised shape is real too, so the bull no longer shows through.
- **Real lettering in chrome:** RAM 1500, RAM 2500, RAM 3500, HEMI, CHARGER, DURANGO, DODGE and TRADESMAN on the doors, hoods and tailgates.
- Seven models: Ram 1500, the 1995 Ram 1500, Ram 2500, Ram 3500, '07 Charger, Durango and the '79 Tradesman van.

## New in v1.8.1

- **Fix: one car file was damaged.** The medium-distance Honda Civic (`blista2_mid`) of v1.8.0 had one broken part. Please update.
- **Real Cadillac badges:** the official crest, V-Series badge, wreath and script on the Escalade, CTS-V, Fleetwood Brougham and Seville, in place of the drawn ones. The old Albany relief no longer shows through.
- **Lexus IS 300:** the Lexus emblem, LEXUS and IS 300 lettering in place of Emperor Sultan.
- **Tesla Model S:** the Tesla T, TESLA and MODEL S lettering in place of Coil Raiden.
- **Jaguar XE SV:** the leaper and Jaguar lettering on the grille, the trunk and the steering wheel in place of Ocelot.
- **Lamborghini Urus:** the Lamborghini script and the real Urus badge on the sides. The white patch is gone.
- **Official Chevrolet, Buick and Audi marks** in place of the drawn ones.

## New in v1.8.0

![Real brands on the clothes](docs/preview_v180_clothes.png)
![Real badges and jerseys](docs/preview_v180_badges.png)

- **Real brands on the clothes:** 122 new prints and 415 item and shop names. The real logos sit where the made-up ones were, in the same size and ink.
- **Real team jerseys:** Miami Heat, Dolphins and Marlins kits with their real logos, NBA and NFL marks and the Nike swoosh, in the stores, at the arena and on people in the street. 81 textures.
- **Mercedes-Benz stars** on the Dubsta, both Schafters, the XLS and the Spritz, and **Honda badges** on the Sugoi, Chavos XS and Blista, as real 3D parts of the cars.
- **Fix:** some pictures had small broken blocks in them.

| In the game | With the mod |
|---|---|
| Eris, Heat | **Nike**, **Adidas** |
| Santo Capra, Didier Sachs, Sessanta Nove | **Versace**, **Gucci**, **Louis Vuitton** |
| Adorn, Le Chien, Blagueurs | **Ferragamo**, **Chanel**, **Balenciaga** |
| Orson Keele, OK Jeans, Flying Bravo, Hinterland | **Tommy Hilfiger**, **Tommy Jeans**, **Nautica**, **Timberland** |
| Bigness, Güffy, Shodi, Anna Rex, Stacha | **Supreme**, **Stüssy**, **FUBU**, **Michael Kors**, **GUESS** |
| Slinger, Ranch, HVY, Ugglies | **Levi's**, **Wrangler**, **Caterpillar**, **Crocs** |
| Crowex, Blanc & Giroux | **Rolex**, **Audemars Piguet** |

Known limits: Manor clothes keep the game's logo, and so do patterns knitted or sewn into the fabric.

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

### 3. Clothes and shops: `clothes_and_shops`
415 item and shop names, such as Nike Air Max 90, Air Jordan 1 High and Versace. The pictures are in `mods\textures\real-brands\streetwear\` and `jerseys\`.

### 4. Real Miami Radio (experimental, off by default)
**v1.5.1 could crash the game while loading.** The crash came right after the five radio stations were added, and stopped when only the radio script was turned off. Since v1.5.2 the radio is not installed unless you ask for it, and installing v1.5.2 turns off a copy left by v1.5.1. Your music files are kept.

To try it anyway, run this in the extracted folder: `Install.bat -IncludeRadio`. If the game crashes while loading, run `Install.bat` again to turn it off.

---

## Requirements
- GTA VI build **1.0.2.1** (story mode / offline only)
- **VISE 1.2.1 or newer** is best: older versions (0.9.5 and up) run the mod, but car badges can stay white (`vise_core.dll`, `plugins\vise-luau.asi`, `plugins\vise-textures.asi`, and `plugins\vise-vfs.asi` for the car badges) on **VODKA**, **larp**, or **VIctory**

---

## Installation
1. Close the game.
2. Extract the zip into a folder and double-click **`Install.bat`**.
3. Press **Install** (or **Update** if an older version is there), then start the game.

To remove the mod, open `Install.bat` again and press **Uninstall**. No game file is changed.

If you used the old mod `mods\RealBrands_BySFXenzo.asi`, remove it first. It can crash the game.

---

## Uninstall
Open `Install.bat` and press **Uninstall**.

---

## License
MIT License for the scripts, see [LICENSE](LICENSE). The car files are edited versions of the game's own files, so parts of them belong to Rockstar Games. Real-world vehicle and firearm trademarks belong to their respective owners; for non-commercial offline single-player immersion only.

## Credits

- **[retsamekohC](https://github.com/retsamekohC)**: the idea, the card list and the texture keys for Randy's phone album and his WANTED board.

portwatch-verify-p3gyi7ztprsy
