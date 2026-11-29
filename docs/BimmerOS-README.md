# Bimmer-OS (`v0.2.0`) — Complete User & Technical Guide

**Modern Pure Matte-Black BMW G-Series Inspired Android Home Launcher (`CATEGORY_HOME`) for `1280×480` Snapdragon / MTK KSW Head Units**

[**⬇ Download Latest `BimmerOS-v0.2.0.apk`**](https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/apks/BimmerOS-v0.2.0.apk)

Engineered for zero night glare, instant touch & iDrive rotary control, universal app customization, 32-bit USB Audio DAC management, dual **`● CAN · ● OBD` traffic-light telemetry diagnostics**, and deep BMW CANBUS / BimmerDash integration.

---

## Screenshots

| Page 1 Cockpit (Ice Blue · Android Auto & Live OBD) | Page 1 Cockpit (Classic BMW Amber Night Theme) |
| :---: | :---: |
| ![Page 1 Cockpit Ice Blue](screenshots/bos_01_cockpit_blue.png) | ![Page 1 Cockpit BMW Amber](screenshots/bos_02_cockpit_amber.png) |
| **Page 2 Customizable Tiles & Audio Card** | **Tile Picker (10 Editable Slots + Live Widgets)** |
| ![Page 2 Customizable Tiles](screenshots/bos_03_page2_tiles.png) | ![Tile Picker Modal](screenshots/bos_04_tile_picker.png) |
| **HiFi USB Audio DAC (Unclamped Master Volume)** | **PIN-Unlocked KSW Hardware Factory Settings** |
| ![HiFi USB DAC](screenshots/bos_05_hifi_dac.png) | ![KSW Factory Settings](screenshots/bos_06_factory_settings.png) |

---

## Highlights (`v0.2.0`)

- **Dual `● CAN · ● OBD` Traffic-Light Indicator:**
  - Independent real-time status dots in the top bar for **KSW CANBUS (`CAN`)** and **BimmerDash Bluetooth OBD (`OBD`)**:
    - 🟢 **Green:** Working & actively streaming live telemetry.
    - 🟠 **Amber (Pulsing):** Connecting, waking from ACC standby, or re-syncing Bluetooth.
    - 🔴 **Red:** Failed, disconnected, or adapter offline.
  - Tap the pill anytime for a 1-tap **Quick BT Re-Sync (`AT#CC` + OBD reconnect)**.
- **Unified OTA Update Hub (`Setup → Software Updates`):**
  - Checks, downloads, verifies SHA-256 checksums, and installs updates for **both Bimmer-OS and BimmerDash** from one central settings screen (and illuminates a green notification badge on the `Setup` dock icon when a new release is out).
- **Pure Matte-Black Night UI:** Zero blue glare, subtle BMW ambient accents (`Ice Blue`, `BMW Amber`, `M-Red`, `Pure`), and a 10-second auto-returning **About** screen.
- **Multi-Page Sliding Cockpit + BMW iDrive Rotary Control:** Smooth side-swipe & rotary-dial navigation across Page 1 & Page 2 with zero infinity scroll (rotating left past Tile 0 enters the outer left dock). Only `Android Auto & Maps` is locked — all 10 other slots can hold any built-in live widget or installed Android app.
- **Unified 4-Source Now Playing & Transport Controls:** Live Track Title, Artist, Album Art, and background media controls across ZLink Android Auto / CarPlay, Head-Unit MediaSession apps, KSW USB Music (ID3 + embedded art), and Phone Bluetooth AVRCP.
- **Real Installed App Icons & Live Package Sync:** Dynamically renders each app's real Android launcher icon across the Apps Drawer, Quick Shortcuts, Custom Tiles, and Tile Picker, auto-refreshing whenever apps are installed or removed.
- **Automatic BMW Chassis & iDrive Detection:** Reads KSW `CarDisplayParam` + `ProtocolData` automatically (e.g. `BMW E60 · CCC`, `BMW E92 · CIC`, `BMW E70 · CIC`, `BMW F48 · NBT`).
- **Auto `HiFi` (USB DAC) / `LoFi` (Analog AUX) Audio Engine:** Automatically detects any USB Audio DAC with live master USB volume (`0–15`), safe-volume unclamp (`audio.safemedia.bypass`), and 1-tap USB DAC hardware companion launch — or falls back cleanly to built-in KSW head-unit DSP EQ (`LoFi`).
- **Seamless BimmerDash Integration & Unit Sync:** Silently starts BimmerDash's background OBD telemetry service on boot, coordinates Bluetooth Re-Sync / Reset cleanly without `goc_spp` contention, and syncs `MPH`/`KM/H` & `RHD`/`LHD` across both apps.
- **PIN-Protected Real KSW Factory Settings + Reversible 1-Tap Debloat:** Complete 4-tab KSW hardware settings bridge (full read/write `Settings.System` + custom PIN) plus 1-tap reversible OS debloat & speed tuning.

---

## Compatibility: Hidden Settings, OBD2 Adapters & Root vs Unrooted Units

- **Works When Stock Launcher Hides Android Settings:** Stock KSW firmware hides the native Android `Settings` icon and disables its Bluetooth submenu. Bimmer-OS bypasses this cleanly — **`🏠 SET DEFAULT HOME`** and **`ANDROID SETUP`** in Bimmer-OS Settings open the real underlying Android Settings & Default Home screens directly in one tap.
- **Unrooted Stock Head Units (Works Out of the Box):**
  - Full G-Series Home Launcher, iDrive rotary navigation, customizable widget/app tiles, live 25 Hz BMW CANBUS + BimmerDash OBD2 telemetry, ZLink Wireless Android Auto / USB / Phone BT Now Playing & media controls, USB DAC detection & live volume slider, OEM BMW iDrive switching, and OTA updates all work **with zero root**.
  - For head-unit local media apps (`Spotify`, `YouTube Music`, `DAB-Z`), enable **Bimmer-OS Media** once under **`ANDROID SETUP` → Apps & notifications → Special app access → Notification access** *(granted automatically on rooted units)*.
- **Rooted Head Units (or One-Time `adb` Grant):**
  - Advanced OS-level system modifications — **1-Tap OS Bloatware Disable** (`pm disable-user`), writing **KSW Factory `Settings.System` hardware flags** & built-in KSW DSP EQ, and permanent `/system/build.prop` **USB DAC Safe-Volume Unclamp** across reboots — require `su` root *(settings/unclamp flags can also be unlocked without root via a one-time `adb` `WRITE_SETTINGS` / `WRITE_SECURE_SETTINGS` grant)*.
- **OBD2 Adapter Requirement (via BimmerDash):** Use a **Classic Bluetooth (`BT 2.0 / 3.0` SPP)** or **Dual-Mode (`BT 3.0 + BLE`)** adapter (e.g. `vLinker BM / MC+`, `Carista`, `iCar Pro BT 3.0 / 2S`, `OBDLink LX / MX+`, `ELM327 BT`), paired directly via **`⚙ CAR` → `SCAN`** in BimmerDash — **BLE-only (`4.0 LE`)** and **Wi-Fi** dongles are not supported on KSW's `gocsdk` stack.
