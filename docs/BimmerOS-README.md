# Bimmer-OS (`v0.3.2`)

[**⬇ Download Latest `BimmerOS-v0.3.2.apk`**](https://raw.githubusercontent.com/Bownesy/bimmer-updates-/main/apks/BimmerOS-v0.3.2.apk)

Modern, pure matte-black **BMW G-Series inspired Android Home Launcher (`CATEGORY_HOME`)** for `1280×480` Snapdragon KSW head units, engineered for zero night glare, instant touch & iDrive rotary control, universal app customization, and deep BMW CANBUS / BimmerDash integration.

## Screenshots

| Page 1 Cockpit (Ice Blue · Android Auto & Live OBD) | Page 1 Cockpit (Classic BMW Amber Night Theme) |
| :---: | :---: |
| ![Page 1 Cockpit Ice Blue](screenshots/bos_01_cockpit_blue.png) | ![Page 1 Cockpit BMW Amber](screenshots/bos_02_cockpit_amber.png) |
| **Page 2 Customizable Tiles & Audio Card** | **Tile Picker (10 Editable Slots + Live Widgets)** |
| ![Page 2 Customizable Tiles](screenshots/bos_03_page2_tiles.png) | ![Tile Picker Modal](screenshots/bos_04_tile_picker.png) |
| **HiFi USB Audio DAC (FiiO JA11 5-Band PEQ Studio)** | **PIN-Unlocked KSW Hardware Factory Settings** |
| ![HiFi USB DAC](screenshots/bos_05_hifi_dac.png) | ![KSW Factory Settings](screenshots/bos_06_factory_settings.png) |

## Highlights (`v0.3.2`)
- **First-Tap Android Auto / CarPlay App Chooser:** Tapping the **Open AA** / dock **AUTO** shortcut prompts you on first click to pick your head unit's CarPlay / Android Auto app (`ZLink`, `ZLink5`, `Headunit Reloaded`, `AutoKit`, `Carlinkit`, `TLink`, `SpeedPlay`, or any installed app) — changeable anytime under **Setup → Android Auto / CarPlay App**.
- **Standard KSW Harness AUX Audio Routing Fix:** Automatically switches `wits_pms` (`CenterService`) to Android/All-Apps Audio (`WitsCommand OPEN_MODE = 13` / `SRC_ALL_APP` + `ANDROID_MODE = 602`), fixes OEM iDrive exit/entry (`CAR_MODE = 601`), unmutes `STREAM_MUSIC`, adds rootless `Settings.System` EQ fallback, and exposes an Android `STREAM_MUSIC` volume slider + 1-tap **↻ SYNC AUX** inside **LoFi AUX** for units without a USB DAC.
- **Native Offline FiiO JA11 5-Band Hardware USB HID PEQ Studio:** Built-in 100% offline USB HID controller (`VID 0x2972`, `PID 0x0101`/`0x0102`) for the FiiO / JadeAudio JA11 hardware DSP — live 5-band Parametric EQ (`Frequency`, `Gain`, `Q`, `Peak`/`Low-Shelf`/`High-Shelf`), live SVG biquad frequency response curve, auto anti-clip preamp, 0–60 hardware DAC volume, cabin presets (`BMW HiFi Punch`, `Deep Subbass`, `Harman Target`, `Vocal Clarity`), and permanent **Save to JA11 Flash (`0x19`)**, plus Android global AudioFX DSP fallback for non-HID DACs.
- **Pure Matte-Black Night UI:** Zero blue glare, subtle BMW ambient accents (`Ice Blue`, `BMW Amber`, `M-Red`, `Pure`), and a 10-second auto-returning **About** screen.
- **Multi-Page Sliding Cockpit + BMW iDrive Rotary Control:** Smooth side-swipe & rotary-dial navigation across Page 1 & Page 2 with zero infinity scroll (rotating left past Tile 0 enters the outer left dock). Only `Android Auto & Maps` is locked — all 10 other slots can hold any built-in live widget or installed Android app.
- **Unified 4-Source Now Playing & Transport Controls:** Live Track Title, Artist, Album Art, and background media controls across ZLink Android Auto / CarPlay, Head-Unit MediaSession apps, KSW USB Music (ID3 + embedded art), and Phone Bluetooth AVRCP.
- **Real Installed App Icons & Live Package Sync:** Dynamically renders each app's real Android launcher icon across the Apps Drawer, Quick Shortcuts, Custom Tiles, and Tile Picker, auto-refreshing whenever apps are installed or removed.
- **Automatic BMW Chassis & iDrive Detection:** Reads KSW `CarDisplayParam` + `ProtocolData` automatically (e.g. `BMW E60 · CCC`, `BMW E70 · CIC`, `BMW F48 · NBT`).
- **Auto `HiFi` (USB DAC) / `LoFi` (Analog AUX) Audio Engine:** Automatically detects any USB Audio DAC with live master USB volume (`0–15`), safe-volume unclamp (`audio.safemedia.bypass`), and 1-tap USB DAC hardware companion launch — or falls back cleanly to built-in KSW head-unit DSP EQ (`LoFi`).
- **Seamless BimmerDash Integration & Unit Sync:** Silently starts BimmerDash's background OBD telemetry service on boot, coordinates Bluetooth Re-Sync / Reset cleanly without `goc_spp` contention, and syncs `MPH`/`KM/H` & `RHD`/`LHD` across both apps.
- **PIN-Protected Real KSW Factory Settings + Reversible 1-Tap Debloat:** Complete 4-tab KSW hardware settings bridge (full read/write `Settings.System` + custom PIN) plus 1-tap reversible OS debloat & speed tuning.

## Compatibility: Hidden Settings, OBD2 Adapters & Root vs Unrooted Units

- **Works When Stock Launcher Hides Android Settings:** Stock KSW firmware hides the native Android `Settings` icon and disables its Bluetooth submenu. Bimmer-OS bypasses this cleanly — **`🏠 SET DEFAULT HOME`** and **`ANDROID SETUP`** in Bimmer-OS Settings open the real underlying Android Settings & Default Home screens directly in one tap.
- **Unrooted Stock Head Units (Works Out of the Box):**
  - Full G-Series Home Launcher, iDrive rotary navigation, customizable widget/app tiles, live 25 Hz BMW CANBUS + BimmerDash OBD2 telemetry, ZLink Wireless Android Auto / USB / Phone BT Now Playing & media controls, USB DAC detection & live volume slider, and OEM BMW iDrive switching all work **with zero root**.
  - For head-unit local media apps (`Spotify`, `YouTube Music`, `DAB-Z`), enable **Bimmer-OS Media** once under **`ANDROID SETUP` → Apps & notifications → Special app access → Notification access** *(granted automatically on rooted units)*.
- **Rooted Head Units (or One-Time `adb` Grant):**
  - Advanced OS-level system modifications — **1-Tap OS Bloatware Disable** (`pm disable-user`), writing **KSW Factory `Settings.System` hardware flags** & built-in KSW DSP EQ, and permanent `/system/build.prop` **USB DAC Safe-Volume Unclamp** across reboots — require `su` root *(settings/unclamp flags can also be unlocked without root via a one-time `adb` `WRITE_SETTINGS` / `WRITE_SECURE_SETTINGS` grant)*.
- **OBD2 Adapter Requirement (via BimmerDash):** Use a **Classic Bluetooth (`BT 2.0 / 3.0` SPP)** or **Dual-Mode (`BT 3.0 + BLE`)** adapter (e.g. `vLinker BM / MC+`, `iCar Pro BT 3.0 / 2S`, `OBDLink LX / MX+`, `ELM327 BT`), paired directly via **`⚙ CAR` → `SCAN`** in BimmerDash — **BLE-only (`4.0 LE`)** and **Wi-Fi** dongles are not supported on KSW's `gocsdk` stack.

## Build Locally
```bash
cd app && ./build.sh
```
Output: `dist/BimmerOS-v0.3.2.apk` (or set `OUT_APK`, `KEYSTORE`, `KEY_ALIAS`, `KEY_PASS`). Future updates can be installed directly inside **Bimmer-OS Settings → Software Updates (OTA)**.
