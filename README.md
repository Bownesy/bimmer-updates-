# BimmerDash & Bimmer-OS — Official Releases, Guides & OTA Channel

Welcome to the official public release repository and **Over-The-Air (OTA) Update Channel** for **BimmerDash** and **Bimmer-OS** — custom-engineered software for `1280×480` Snapdragon / MTK KSW BMW Android head units (`CCC · CIC · NBT · EVO`).

---
The main program is BimmerDash, BimmerOS will work without it but a vast amount of features won't.

## Quick Downloads (Latest Release-Signed APKs)

| Application | Latest Version | Direct APK Download | Dedicated Guide |
| :--- | :---: | :---: | :---: |
| **BimmerDash** *(Digital Telemetry Cluster, Road Dyno + Datalogger & 15-ECU Diagnostics)* | **`v2.0.2`** | [**Download `BimmerDash-v2.0.2.apk`**](https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/apks/BimmerDash-v2.0.2.apk) | [BimmerDash Full Guide](docs/BimmerDash-README.md) |
| **Bimmer-OS** *(Pure Matte-Black G-Series Home Launcher & HiFi DAC Engine)* | **`v0.3.3`** | [**Download `BimmerOS-v0.3.3.apk`**](https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/apks/BimmerOS-v0.3.3.apk) | [Bimmer-OS Full Guide](docs/BimmerOS-README.md) |

- **OTA Manifest Feed:** [`manifest.json`](https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/manifest.json)
- **In-App OTA Updates:** Once installed, future releases can be downloaded, SHA-256 verified, and installed in **one tap** directly inside either app:
  - **In Bimmer-OS:** Open **Setup (`⚙`) → Software Updates (OTA) → `⬇ CHECK`** (updates both **Bimmer-OS** and **BimmerDash** from one screen).
  - **In BimmerDash:** Open **`⚙ CAR` → `⬇ UPDATE`**.

---

# 1. BimmerDash (`v2.0.2`)

**Digital Telemetry Cluster, 15-Module BMW Diagnostics & Floating HUD for BMW Android Head Units (`CCC · CIC · NBT · EVO`)**

BimmerDash turns aftermarket Snapdragon/MTK KSW BMW Android head units (`1280×480` widescreen) into a modern digital instrument cluster with live **25 Hz CANBUS** telemetry, **BMW D-CAN / OBD-II** gauges, **ZLink Wireless Android Auto coexistence**, a **15-ECU BMW Diagnostic Scanner**, and a draggable **Floating HUD Overlay** — **all in a single standalone APK with ZERO root required**.

### BimmerDash Screenshots

| Comfort Mode (Live D-CAN + Boost) | Sport Mode (Dual Power & Torque Dials) |
| :---: | :---: |
| ![Comfort Mode](docs/screenshots/bd_01_comfort.png) | ![Sport Mode](docs/screenshots/bd_02_sport.png) |
| **Sport+ Track Mode (M Shift Lights + 2×2 ECU Grid)** | **Live Sensors (12-Card DDE6 · 6HP EGS · KOMBI)** |
| ![Sport+ Mode](docs/screenshots/bd_03_sportplus.png) | ![Live Sensors](docs/screenshots/bd_04_sensors.png) |
| **15-Module BMW Diagnostics (Read & Clear DTCs)** | **Vehicle & OBD Setup (v2.0.2 · Reboot HU · Larger Pills)** |
| ![15-Module Diagnostics](docs/screenshots/bd_05_diag.png) | ![Vehicle & OBD Setup](docs/screenshots/bd_06_setup.png) |
| **Condensed Temps-Only Floating HUD (`22sp` Bold)** | **Tuner Datalogger & Road Dyno (Built-In Demo Preview)** |
| ![Floating HUD](docs/screenshots/bd_07_hud.png) | ![Road Dyno](docs/screenshots/bd_08_dyno.png) |

### BimmerDash Key Features

- **Works Alongside Stock ZLink Wireless Android Auto (No Root!):**
  - Connects directly to Bluetooth OBD adapters (`vLinker BM+`, `Carista`, `ELM327`, `OBDII`, etc.) through stock KSW `gocsdk`'s built-in `/dev/socket/goc_spp` bridge — keeping ZLink Wireless Android Auto / CarPlay and factory hands-free Bluetooth 100% untouched.
  - Built-in **`SCAN`** discovery (`AT#MX` + `AT#SD` via `/dev/socket/goc_serial`) lets you find and select your OBD adapter right inside the app, even on locked-down head units where Android Bluetooth settings are hidden.
  - Automatic fallback to standard Android Native Bluetooth RFCOMM on unlocked / non-KSW units.
- **25 Hz Wired KSW CANBUS Telemetry:**
  - Zero-lag Speed, RPM, Fuel Level, Range, Ambient Temperature, Handbrake, Seatbelt, and live individual Door / Bonnet / Boot open warnings via `wits_pms`.
- **Pure BMW `6F1` D-CAN + Universal OBD-II Mode 01:**
  - Native BMW **DDE6 (`0x12`)** & **EGS 6HP (`0x18`)** support: uncapped `3.0+ bar` Boost Pressure, `300–1,650+ bar` Common Rail Pressure, Coolant Temp, Calibrated ECU Battery Voltage, and automatic **COMFORT / SPORT / SPORT+ (`M1–M6`)** mode switching from the shifter & Sport button.
  - Universal **OBD-II Mode 01** support for **CIC / NBT / EVO**, **N57 / N47**, **N54 / N55**, and naturally aspirated petrol BMWs.
- **8 BMW Chassis Silhouettes & 6 Engine Profiles (`⚙ CAR`):**
  - Top-down vector vehicle graphics with live animated doors/bonnet/boot for **E60**, **E61 Touring**, **E90**, **E92 Coupe**, **E70 X5**, **E82 Coupe**, **F10**, and **F30**.
  - Presets for `M57 535d/335d`, `M57 530d/330d`, `N57/N47 Diesel`, `N54/N55 Turbo Petrol`, `N52/S65 NA Petrol`, and `Universal BMW OBD-II`.
  - Clean whole-number tachometer scale, live instantaneous MPG / L/100km swing gauge, Sport HP/Nm dials, and **SPORT+ Track Telemetry** (dual BMW dials + M converging shift-light bar + 2×2 live ECU telemetry grid for Boost, Power/Torque, Fuel Rail + Fuel Temp, Intake Air Temp + Barometric Pressure, and Coolant/Oil/Gearbox/Battery strip).
- **15-Module BMW Diagnostics (`DIAG`), Tuner Datalogger & Road Dyno (`DYNO`), Live Sensors (`SENSORS`) & Service Status (`SERVICE`):**
  - **Tuner Datalogger, Road Dyno PDF & xHP Shift Advisor (`DYNO`):** High-rate `CSV` datalogger capturing RPM, CAN Speed, Gear, Boost Actual/Target, Rail Actual/Target, Air Mass Actual/Expected (`mg/stk` + `kg/h`), Charge-Air IAT, Coolant, Oil, Fuel Temp, EGS Oil, Baro, Ambient, and Battery into `/Download/BimmerDash/`. Automatically plots & exports an `SAE J1349` corrected **BimmerDash // Performance Lab** vector **PDF Dyno Sheet** on Stop (with tap-to-replay on any saved `.csv`), computes optimal `1→2`..`5→6` **xHP WOT shift RPMs**, includes stationary **`✨ DEMO DYNO`**, and serves files over **`:8765` Wi-Fi Share**.
  - **Multi-Module Diagnostics:** On-demand scan across 15 BMW D-CAN ECUs (`DDE/DME`, `EGS`, `DSC`, `KOMBI`, `CAS`, `TLC`, `FLA/AFS`, `HUD`, `PDC`, `LM/FRM`, `IHKA`, `KGM/JBE`, `SZL`, `MOSTGW`, `CCC/CIC`) with built-in BMW hex DTC descriptions + per-module or Clear All fault memory (plus universal OBD-II Mode 03/04 fallback).
  - **Live Sensors Dashboard:** 12-card multi-ECU live telemetry including Boost, Barometric Pressure, Fuel Rail Pressure, Fuel Temp, Coolant, Intake Air Temp (IAT), Engine Oil, 6HP Gearbox Sump Oil Temp, Power/Torque, Battery Health, Instant Fuel Economy, and KOMBI Odometer.
  - **Service Status (CBS):** Reads real KOMBI (`0x60`) odometer & date/time, battery & thermal health, and resettable BMW service countdown trackers.
  - **Night Auto-Dim & ACC Standby Protection:** Follows head-unit headlight dimming, cleanly pauses Bluetooth SPP during short ACC stops (`SCREEN_OFF`), automatically self-heals `gocsdk` / ELM327 in-band, and adds a 2-tap confirm **`⏻ REBOOT`** head-unit button in **`⚙ CAR`** (rooted units).
- **Condensed Temps-Only Floating HUD Overlay, In-App OTA Updater & Cross-App Sync:**
  - Float large, driver-distance readable **`22sp` bold** live temps (**`CLT · OIL · IAT · EGS`** with red overheat thresholds and Door Alerts) over ZLink Android Auto / Maps, with larger thumb-friendly **`CAR` setup pills**, optional **Auto-HUD** inside `⚙ CAR`, and two-way `MPH`/`KM/H` + `RHD`/`LHD` unit synchronization with **Bimmer-OS**.
  - Built-in **SHA-256 verified OTA Updater** (`⚙ CAR` → `⬇ UPDATE`).

### Supported OBD2 Adapters & Setup Guide

- **Supported (Classic Bluetooth SPP / Dual-Mode):** Any **Classic Bluetooth (`BT 2.0 / 3.0` SPP)** or **Dual-Mode (`BT 3.0 + BLE`)** OBD2 adapter — including **Vgate vLinker BM / MC+ (BT 3.0 / Dual-Mode)**, **Carista OBD2**, **Vgate iCar Pro BT 3.0 / 2S**, **OBDLink LX / MX+**, **Veepeak Mini Bluetooth (Android)**, and standard **ELM327 Bluetooth (`OBDII` / `V-LINK`)** dongles.
- **Supported (MHD / THOR & Wi-Fi OBD2):** **MHD Universal Wi-Fi**, **MHD Orange (E-Series K+DCAN TCP `:23`)**, **MHD Black (ENET HSFZ `:6801`)**, **THOR Wi-Fi (`192.168.4.1:23`)**, and **Wi-Fi ELM327 (`192.168.0.10:35000`)** — pick **`MHD / THOR Wi-Fi`** or **`Wi-Fi ELM327`** under **`⚙ CAR` → `OBD TRANSPORT`**.
- **Not Supported on KSW Head Units:** **BLE-only (`Bluetooth 4.0 LE` GATT-only)** OBD adapters over `gocsdk`.
- **Step-by-Step Installation:**
  1. Download [**`BimmerDash-v2.0.2.apk`**](https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/apks/BimmerDash-v2.0.2.apk) and install it on your BMW Android head unit (via USB stick, browser, or `adb install`).
  2. Launch **BimmerDash** and tap **`⚙ CAR`** (top-right):
     - Choose your **BMW Chassis** and **Engine / ECU Profile**.
     - Make sure your phone is **not** actively connected to the OBD dongle, then tap **`SCAN`** next to `OBD BT MAC` and pick your Bluetooth OBD adapter (e.g. `vLinker`, `CARISTA`, `V-LINK`, `OBDII`).
     - Optionally tap **`OVERLAY PERM`** (for Floating HUD over ZLink) and **`TRACK ID`**.
     - Tap **`SAVE & APPLY`**.
  3. Tap the left dial to switch **MPH / KM/H**, tap the right dial to cycle **COMFORT / SPORT / SPORT+**, or use the iDrive controller (`Left/Right` = Mode, `Up/Down` = Units, `Click` = Reset Peaks).

---

# 2. Bimmer-OS (`v0.3.3`)

**Pure Matte-Black BMW G-Series Inspired Android Home Launcher (`CATEGORY_HOME`) for `1280×480` KSW Head Units**

Bimmer-OS replaces the stock KSW launcher with a zero-glare matte-black BMW G-Series cockpit featuring instant touch & iDrive rotary control, 10 customizable widget/app tiles, live 4-source Now Playing, auto-detect 32-bit USB Audio DAC control, dual **`● CAN · ● OBD` traffic-light diagnostics**, and a unified **OTA Update Hub**.

### Bimmer-OS Screenshots

| Page 1 Cockpit (Ice Blue · Android Auto & Live OBD) | Page 1 Cockpit (Classic BMW Amber Night Theme) |
| :---: | :---: |
| ![Page 1 Cockpit Ice Blue](docs/screenshots/bos_01_cockpit_blue.png) | ![Page 1 Cockpit BMW Amber](docs/screenshots/bos_02_cockpit_amber.png) |
| **Page 2 Customizable Tiles & Audio Card** | **Tile Picker (10 Editable Slots + Live Widgets)** |
| ![Page 2 Customizable Tiles](docs/screenshots/bos_03_page2_tiles.png) | ![Tile Picker Modal](docs/screenshots/bos_04_tile_picker.png) |
| **HiFi USB Audio DAC (FiiO JA11 5-Band PEQ Studio)** | **PIN-Unlocked KSW Hardware Factory Settings** |
| ![HiFi USB DAC](docs/screenshots/bos_05_hifi_dac.png) | ![KSW Factory Settings](docs/screenshots/bos_06_factory_settings.png) |

### Bimmer-OS Highlights (`v0.3.3`)

- **First-Tap Android Auto / CarPlay App Chooser:**
  - Tapping the Android Auto / CarPlay shortcut prompts you on first click to pick your installed head-unit app (`ZLink`, `ZLink5`, `Headunit Reloaded`, `AutoKit`, `Carlinkit`, `TLink`, `SpeedPlay`, etc.), changeable anytime under **Setup → Android Auto / CarPlay App**.

- **Standard KSW Harness AUX Audio Fix (No USB DAC Required):**
  - Automatically switches `wits_pms` (`CenterService`) to Android/All-Apps audio (`SRC_ALL_APP 0x0D` + `ANDROID_MODE`), fixes OEM iDrive entry/exit (`CAR_MODE 601`), unmutes Android `STREAM_MUSIC`, and adds an **Android Vol (`0–15`)** slider + 1-tap **`↻ SYNC AUX`** button inside **LoFi AUX**.

- **Native Offline FiiO JA11 5-Band Hardware USB HID PEQ Studio:**
  - Built-in 100% offline USB HID controller (`VID 0x2972`, `PID 0x0101`/`0x0102`) for FiiO / JadeAudio JA11 DACs with live 5-band Parametric EQ (`Frequency`, `Gain`, `Q`, `PK/LSC/HSC`), SVG biquad curve, auto anti-clip preamp, 0–60 DAC volume, cabin presets (`BMW HiFi Punch`, `Deep Subbass`, `Harman Target`, `Vocal Clarity`), and permanent **Save to JA11 Flash**.

- **Dual `● CAN · ● OBD` Traffic-Light Status Bar:**
  - Independent real-time status dots in the top header for **KSW CANBUS (`CAN`)** and **BimmerDash Bluetooth OBD (`OBD`)**:
    - 🟢 **Green:** Working & actively streaming live telemetry.
    - 🟠 **Amber (Pulsing):** Connecting, waking from ACC standby, or re-syncing Bluetooth.
    - 🔴 **Red:** Failed, disconnected, or adapter offline.
  - Tapping the `● CAN · ● OBD` pill triggers a 1-tap **Quick BT Re-Sync (`AT#CC` + OBD reconnect)**.
- **Unified OTA Update Hub (`Setup → Software Updates`):**
  - Checks, downloads, verifies SHA-256 checksums, and installs updates for **both Bimmer-OS and BimmerDash** from one central settings row (and illuminates a green notification dot on the `Setup` dock icon whenever a new version is available).
- **Pure Matte-Black Night UI:** Zero blue glare, subtle BMW ambient accents (`Ice Blue`, `BMW Amber`, `M-Red`, `Pure`), and a 10-second auto-returning **About** screen.
- **Multi-Page Sliding Cockpit + BMW iDrive Rotary Control:** Smooth side-swipe & rotary-dial navigation across Page 1 & Page 2 with zero infinity scroll (rotating left past Tile 0 enters the outer left dock). Only `Android Auto & Maps` is locked — all 10 other slots can hold any built-in live widget or installed Android app.
- **Unified 4-Source Now Playing & Transport Controls:** Live Track Title, Artist, Album Art, and background media controls across ZLink Android Auto / CarPlay, Head-Unit MediaSession apps, KSW USB Music (ID3 + embedded art), and Phone Bluetooth AVRCP.
- **Automatic BMW Chassis & iDrive Detection:** Reads KSW `CarDisplayParam` + `ProtocolData` automatically (e.g. `BMW E60 · CCC`, `BMW E92 · CIC`, `BMW E70 · CIC`, `BMW F48 · NBT`).
- **Auto `HiFi` (USB DAC) / `LoFi` (Standard KSW AUX) Audio Engine:** Automatically detects any USB Audio DAC with live master USB volume (`0–15`), safe-volume unclamp (`audio.safemedia.bypass`), and 1-tap USB DAC hardware companion launch — or routes standard KSW harness AUX audio (`SRC_ALL_APP 0x0D` + `ANDROID_MODE`) cleanly with an **Android Vol (`0–15`)**, KSW DSP EQ, and **↻ SYNC AUX** control (`LoFi`).
- **PIN-Protected Real KSW Factory Settings + Reversible 1-Tap Debloat:** Complete 4-tab KSW hardware settings bridge (full read/write `Settings.System` + custom PIN) plus 1-tap reversible OS debloat & speed tuning.

### Bimmer-OS Installation & Compatibility Guide

1. Download [**`BimmerOS-v0.3.3.apk`**](https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/apks/BimmerOS-v0.3.3.apk) and install it on your head unit (or install/update it directly from Bimmer-OS's built-in OTA updater).
2. Open **Bimmer-OS → Setup (`⚙`)** and tap **`🏠 SET DEFAULT HOME`** to select **Bimmer-OS** as your default Android Home Launcher (bypasses KSW's hidden Android Settings menu in one tap).
3. **Unrooted vs Rooted Head Units:**
   - **Unrooted Stock Head Units:** Full G-Series Home Launcher, iDrive rotary navigation, customizable widget/app tiles, live 25 Hz BMW CANBUS + BimmerDash OBD2 telemetry, ZLink Wireless Android Auto / USB / Phone BT Now Playing & media controls, USB DAC detection & live volume slider, OEM BMW iDrive switching, and OTA updates all work **with zero root**.
   - **Rooted Head Units (or One-Time `adb` Grant):** Unlock **1-Tap OS Bloatware Disable** (`pm disable-user`), writing **KSW Factory `Settings.System` hardware flags** & built-in KSW DSP EQ, and permanent `/system/build.prop` **USB DAC Safe-Volume Unclamp** across reboots.

---

## Disclaimer

BimmerDash and Bimmer-OS are independent enthusiast projects and are **not** affiliated with, endorsed by, or sponsored by BMW AG. All chassis codes and model designations are referenced purely for vehicle compatibility. Always keep your eyes on the road and obey local traffic laws.
