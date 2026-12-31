# BimmerDash (`v2.0.2`)

**Digital Telemetry Cluster & Floating HUD for BMW Android Head Units (CCC · CIC · NBT · EVO)**

BimmerDash turns aftermarket Snapdragon/KSW BMW Android head units (`1280×480` widescreen) into a modern digital instrument cluster with live **25 Hz CANBUS** telemetry, **BMW D-CAN / OBD-II** gauges, **ZLink Wireless Android Auto coexistence**, and a draggable **Floating HUD Overlay** — **all in a single standalone APK with ZERO root required**.

---

## Screenshots

| Comfort Mode (Live D-CAN + Boost) | Sport Mode (Dual Power & Torque Dials) |
| :---: | :---: |
| ![Comfort Mode](docs/screenshots/bd_01_comfort.png) | ![Sport Mode](docs/screenshots/bd_02_sport.png) |
| **Sport+ Track Mode (M Shift Lights + 2×2 ECU Grid)** | **Live Sensors (12-Card DDE6 · 6HP EGS · KOMBI)** |
| ![Sport+ Mode](docs/screenshots/bd_03_sportplus.png) | ![Live Sensors](docs/screenshots/bd_04_sensors.png) |
| **15-Module BMW Diagnostics (Read & Clear DTCs)** | **Vehicle & OBD Setup (v2.0.2 · Reboot HU · Larger Pills)** |
| ![15-Module Diagnostics](docs/screenshots/bd_05_diag.png) | ![Vehicle & OBD Setup](docs/screenshots/bd_06_setup.png) |
| **Condensed Temps-Only Floating HUD (`22sp` Bold)** | **Tuner Datalogger & Road Dyno (Built-In Demo Preview)** |
| ![Floating HUD](docs/screenshots/bd_07_hud.png) | ![Road Dyno](docs/screenshots/bd_08_dyno.png) |

---

## Key Features

- **Works Alongside Stock ZLink Wireless Android Auto (No Root!):**
  - Connects directly to Bluetooth OBD adapters (`vLinker BM+`, `ELM327`, `OBDII`, etc.) through stock KSW `gocsdk`'s built-in `/dev/socket/goc_spp` bridge — keeping ZLink Wireless Android Auto / CarPlay and factory hands-free Bluetooth 100% untouched.
  - Built-in **`SCAN`** discovery (`AT#SD` via `/dev/socket/goc_serial`) lets you find and select your OBD adapter right inside the app, even on locked-down head units where Android Bluetooth settings are hidden.
  - Automatic fallback to standard Android Native Bluetooth RFCOMM on unlocked / non-KSW units.
- **25 Hz Wired KSW CANBUS Telemetry:**
  - Zero-lag Speed, RPM, Fuel Level, Range, Ambient Temperature, Handbrake, Seatbelt, and live individual Door / Bonnet / Boot open warnings via `wits_pms`.
- **Pure BMW `6F1` D-CAN + Universal OBD-II Mode 01:**
  - Native BMW **DDE6 (`0x12`)** & **EGS 6HP (`0x18`)** support: uncapped `3.0+ bar` Boost Pressure, `300–1,650+ bar` Common Rail Pressure, Coolant Temp, Battery Voltage, and automatic **COMFORT / SPORT / SPORT+ (`M1–M6`)** mode switching from the shifter & Sport button.
  - Universal **OBD-II Mode 01** support for **CIC / NBT / EVO**, **N57 / N47**, **N54 / N55**, and naturally aspirated petrol BMWs.
- **8 BMW Chassis Silhouettes & 6 Engine Profiles (`⚙ CAR`):**
  - Top-down vector vehicle graphics with live animated doors/bonnet/boot for **E60**, **E61 Touring**, **E90**, **E92 Coupe**, **E70 X5**, **E82 Coupe**, **F10**, and **F30**.
  - Presets for `M57 535d/335d`, `M57 530d/330d`, `N57/N47 Diesel`, `N54/N55 Turbo Petrol`, `N52/S65 NA Petrol`, and `Universal BMW OBD-II`.
  - Clean whole-number tachometer scale, live instantaneous MPG / L/100km swing gauge, Sport HP/Nm dials, and **SPORT+ Track Telemetry** (dual BMW dials + M converging shift-light bar + 2×2 live ECU telemetry grid for Boost, Power/Torque, Fuel Rail + Fuel Temp, Intake Air Temp + Barometric Pressure, and Coolant/Oil/Gearbox/Battery strip).
- **15-Module BMW Diagnostics (`DIAG`), Tuner Datalogger & Road Dyno (`DYNO`), Live Sensors (`SENSORS`) & Service Status (`SERVICE`):**
  - **Tuner Datalogger, Road Dyno PDF & xHP Shift Advisor (`DYNO`):** High-rate `CSV` datalogger capturing RPM, CAN Speed, Gear, Boost Actual/Target, Rail Actual/Target, Air Mass Actual/Expected (`mg/stk` + `kg/h`), Charge-Air IAT, Coolant, Oil, Fuel Temp, EGS Oil, Baro, Ambient, and Battery into `/Download/BimmerDash/`. Automatically analyzes continuous road pulls (`SAE J1349` corrected HP/Nm/Boost/Rail curve), calculates optimal `1→2`..`5→6` **xHP WOT shift RPMs** from wheel-torque crossover, exports an A4 landscape **BimmerDash // Performance Lab** vector **PDF Dyno Sheet**, lets you tap any saved `.csv` to re-plot/export anytime, includes a stationary **`✨ DEMO DYNO`** preview, and hosts an embedded **`:8765` Wi-Fi Share** server to download logs & PDFs straight to your phone/PC browser.
  - **Multi-Module Diagnostics:** 100% on-demand scan across 15 BMW D-CAN ECUs (`DDE/DME`, `EGS`, `DSC`, `KOMBI`, `CAS`, `TLC`, `FLA/AFS`, `HUD`, `PDC`, `LM/FRM`, `IHKA`, `KGM/JBE`, `SZL`, `MOSTGW`, `CCC/CIC`) with built-in BMW hex DTC descriptions + per-module or Clear All fault memory (plus universal OBD-II Mode 03/04 fallback).
  - **Live Sensors Dashboard:** 12-card multi-ECU live telemetry including Boost, Barometric Pressure, Fuel Rail Pressure, Fuel Temp, Coolant, Intake Air Temp (IAT), Engine Oil, 6HP Gearbox Sump Oil Temp, Power/Torque, Battery Health, Instant Fuel Economy, and KOMBI Odometer.
  - **Service Status (CBS):** Reads real KOMBI (`0x60`) odometer & date/time, battery & thermal health, and resettable BMW service countdown trackers.
  - **Night Auto-Dim & ACC Standby Protection:** Follows head-unit headlight dimming, cleanly pauses Bluetooth SPP during short ACC stops (`SCREEN_OFF`), automatically self-heals `gocsdk` / ELM327 in-band, and adds a 2-tap confirm **`⏻ REBOOT`** head-unit button in **`⚙ CAR`** (rooted units) to clear hard-wedged BT stacks without waiting for deep sleep.
- **Condensed Temps-Only Floating HUD Overlay & Cross-App Sync:**
  - Float large, driver-distance readable **`22sp` bold** live temps (**`CLT · OIL · IAT · EGS`** with red overheat thresholds and Door Alerts) over ZLink Android Auto / Maps, with larger thumb-friendly **`CAR` setup pills**, optional **Auto-HUD** inside `⚙ CAR`, and two-way `MPH`/`KM/H` + `RHD`/`LHD` unit synchronization with **Bimmer-OS**.
  - Live Now Playing Track ID bar (MediaSession + Bluetooth AVRCP).

---

## Supported OBD2 Adapters

- **Supported (Classic Bluetooth SPP / Dual-Mode):** Any **Classic Bluetooth (`BT 2.0 / 3.0` SPP)** or **Dual-Mode (`BT 3.0 + BLE`)** OBD2 adapter — including **Vgate vLinker BM / MC+ (BT 3.0 / Dual-Mode)**, **Carista OBD2**, **Vgate iCar Pro BT 3.0 / 2S**, **OBDLink LX / MX+**, **Veepeak Mini Bluetooth (Android)**, and standard **ELM327 Bluetooth (`OBDII` / `V-LINK`)** dongles.
- **Supported (MHD / THOR & Wi-Fi OBD2):** **MHD Universal Wi-Fi**, **MHD Orange (E-Series K+DCAN TCP `:23`)**, **MHD Black (ENET HSFZ `:6801`)**, **THOR Wi-Fi (`192.168.4.1:23`)**, and **Generic Wi-Fi ELM327 (`192.168.0.10:35000`)** — select **`MHD / THOR Wi-Fi`** or **`Wi-Fi ELM327`** under **`⚙ CAR` → `OBD TRANSPORT`** and tap **`PROBE`** to auto-detect your active Wi-Fi adapter endpoint.
- **Not Supported on KSW Head Units:** **BLE-only (`Bluetooth 4.0 LE` GATT-only)** OBD adapters over `gocsdk`.
- **100% Rootless & Works Even When Android Settings Is Hidden:**
  - **Zero Root Required:** Every feature in BimmerDash — 25 Hz CANBUS, `SCAN` discovery, simultaneous ZLink + D-CAN OBD2, 15-module `DIAG`, `SENSORS`, `SERVICE`, Floating HUD, Track ID, and `AT#P0 → AT#P1` Bluetooth soft-reset — works on **100% unrooted stock head units** *(on rooted units, Bluetooth self-healing also uses fast `gocsdk` worker respawn)*.
  - **Bypasses Hidden Settings & Phone Filters:** KSW's Phone menu hides non-phone devices and KSW's stock launcher hides the Android `Settings` icon — **`⚙ CAR` → `SCAN`** bonds directly via `gocsdk` (`AT#SD` + `/dev/socket/goc_spp`), while **`OVERLAY PERM`** and **`TRACK ID`** jump straight into Android's hidden permission toggle pages via explicit system intents. *(Tip: Modern BT 3.0 / Dual-Mode adapters bond automatically via SSP; if an older legacy BT 2.0 `OBDII` clone uses a fixed `1234` PIN, set your PIN to `1234` in KSW's Phone Bluetooth menu).*

---

## Quick Installation

1. Download the latest **`BimmerDash-v2.0.2.apk`** from the [Releases](../../releases) page and install it on your BMW Android head unit (via USB stick, browser, or `adb install`). Future updates can be installed directly inside the app via **`⚙ CAR` → `⬇ UPDATE`**.
2. Launch **BimmerDash** and tap **`⚙ CAR`** (top-right):
   - Choose your **BMW Chassis** and **Engine / ECU Profile**.
   - Tap **`SCAN`** next to `OBD BT MAC` and pick your Bluetooth OBD adapter (e.g. `vLinker`, `V-LINK`, `OBDII`).
   - Optionally tap **`OVERLAY PERM`** (for Floating HUD over ZLink) and **`TRACK ID`**.
   - Tap **`SAVE & APPLY`**.
3. Tap the left dial to switch **MPH / KM/H**, tap the right dial to cycle **COMFORT / SPORT / SPORT+**, or use the iDrive controller (`Left/Right` = Mode, `Up/Down` = Units, `Click` = Reset Peaks).

---

## Building from Source

Requires **JDK 8+** and **Android SDK** (`platforms;android-29` and `build-tools;30.0.3` or newer):

```bash
export ANDROID_HOME=/path/to/android/sdk
export JAVA_HOME=/path/to/jdk
./build.sh
```

To sign with your own release keystore:

```bash
KEYSTORE=/path/to/release.jks KEY_ALIAS=myalias KEY_PASS=secret ./build.sh
```

Output APK is written to `dist/BimmerDash.apk`.

---

## Disclaimer

BimmerDash is an independent open-source enthusiast project and is **not** affiliated with, endorsed by, or sponsored by BMW AG. All chassis codes and model designations are referenced purely for vehicle compatibility. Always keep your eyes on the road and obey local traffic laws.

## License

MIT License — see [LICENSE](LICENSE).
