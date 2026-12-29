# UmbraWay

**Urban shade map & cool refuges for big cities** — built with **Flutter** (Android & iOS) using **100% free open data**, zero API keys, zero accounts, zero ads, and zero tracking.

## Features
- **Interactive Shade Map** — Powered by `flutter_map` + OpenStreetMap building heights (`Overpass API`), projecting live convex-hull cast shadows on the device for **both Northern & Southern hemispheres**. Scrub the **06:00–21:30** time slider to preview shade and get instant sidewalk guidance.
- **Cool Refuges** — Filterable nearby markers for **drinking fountains, parks, benches, shelters, and public toilets**, with walking distance, time estimate, and 1-tap external navigation.
- **Environmental Traffic Light (Open-Meteo)** — Free, keyless weather, feels-like temperature, UV index, European AQI / PM2.5 / O₃, and pollen (with graceful `N/A` handling outside Europe).
- **Any City** — Search by name (Open-Meteo geocoding), use GPS, or pan the map and tap "Search this area".
- **Activity Modes** — **Dog Walk** (with **sunlit asphalt vs. shaded sidewalk** temperature estimator & 5-second paw-burn alert), **Run**, and **Baby & Senior**.
- **24-Hour Comfort Timeline & Best Windows** — Highlights the top 2-hour windows today; tap any bar or window to preview the shade on the map at that exact hour.
- **Instant Offline Boot** — Caches last weather/AQI and OSM map data locally in `SharedPreferences` and ships with realistic built-in sample data so it works on first open even offline.

## Supported Languages (8)
- English (`en`)
- Español (`es`)
- Français (`fr`)
- Deutsch (`de`)
- Italiano (`it`)
- Português (`pt`)
- 中文 — Simplified Chinese (`zh`)
- हिन्दी — Hindi (`hi`)

Units (`°C`/`°F`, `m/km` vs `ft/mi`) and Light/Dark theme are switchable live in Settings.

## Stack
- Flutter `3.50.x` / Dart `3.14.x`
- Java `21` / Kotlin JVM `21` / Android `compileSdk = 37`, `targetSdk = 37`
- GitHub Actions (`checkout@v7`, `setup-java@v6`, `upload-artifact@v7` — Node 24 native)

## Build & Verify
```bash
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --release
# On macOS for iOS:
# flutter build ios
```
