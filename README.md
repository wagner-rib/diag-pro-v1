# DIAG_PRO_V1 — Automotive Sound Diagnostic

A Flutter application that diagnoses engine issues through acoustic analysis. Point your phone at the engine, record 10 seconds of audio, and the app matches the sound signature against a reference database to identify faults.

Built for **web, iOS, and Android** from a dark technical design system.

---

## Screens & Flow

```
SCAN tab
  └── Select Vehicle       → pick brand / model / year
        ↓  [INITIALIZE DIAGNOSTIC LINK]
      Acoustic Analysis    → live waveform + mic recording
        ↓  [LISTEN — auto-advances after 3 s]
      Analyzing            → AI matching animation (FFT, harmonic, misfire checks)
        ↓  [completes automatically]
      Diagnostic Report    → fault code, waveform, cause, recommended actions

GARAGE tab
  └── Fleet Inventory      → active vehicle card, 94% health gauge, diagnostic log

METRICS tab
  └── Diagnostic Report    → same report view, accessible directly

PROFILE tab
  └── Technician settings  → scan protocol, sensitivity, account info
```

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3 (Dart) |
| Fonts | Inter (UI) · JetBrains Mono (data/telemetry) via `google_fonts` |
| Graphics | `CustomPainter` — waveforms, circular gauge, dot/line grids |
| Build | Multi-stage Docker (Flutter builder → nginx) |
| Serve | nginx on port **4002** |

---

## Project Structure

```
diag_pro_app/
├── lib/
│   ├── main.dart                          # App entry point + bottom nav shell
│   ├── app_theme.dart                     # Colors, text styles, ThemeData
│   ├── screens/
│   │   ├── scan/
│   │   │   ├── select_vehicle_screen.dart # Step 1: brand grid, model/year selectors
│   │   │   ├── acoustic_analysis_screen.dart # Step 2: live waveform + mic button
│   │   │   └── analyzing_screen.dart      # Step 3: AI processing animation
│   │   ├── diagnostic_report_screen.dart  # Fault code + actions
│   │   ├── garage_screen.dart             # Fleet inventory + health gauge
│   │   └── profile_screen.dart            # Technician settings
│   └── widgets/
│       ├── app_top_bar.dart               # Shared top bar (DIAG_PRO_V1 header)
│       ├── dot_grid_background.dart       # Dot/line grid CustomPainters
│       └── waveform_painter.dart          # Animated waveform, orange ECG, circular gauge
├── web/
│   ├── index.html                         # Flutter web entrypoint
│   └── manifest.json                      # PWA manifest
├── Dockerfile                             # Multi-stage build
├── docker-compose.yml                     # Port 4002 mapping
├── nginx.conf                             # nginx config with gzip + SPA routing
└── pubspec.yaml                           # Dependencies
```

---

## Prerequisites

You need **one** of the following:

| Option | Requires |
|--------|----------|
| Docker / Podman | Docker Engine or Podman (no Flutter install needed) |
| Local Flutter | Flutter SDK ≥ 3.3, Dart ≥ 3.3 |

---

## Running with Docker (recommended)

### 1. Clone the repo

```bash
git clone https://github.com/wagner-rib/diag-pro-v1.git
cd diag-pro-v1
```

### 2. Build the image

```bash
docker build -t diag-pro-app:latest .
```

The build has two stages:
- **Stage 1** — Flutter SDK compiles the Dart code to optimised JavaScript (`flutter build web --release`)
- **Stage 2** — nginx serves the static output

> First build pulls the Flutter image (~4 GB) and compiles — expect 3–5 min.  
> Subsequent builds use the layer cache and take ~90 s.

### 3. Start the container

```bash
docker compose up -d
```

Or without Compose:

```bash
docker run -d --name diag-pro-app -p 4002:80 diag-pro-app:latest
```

### 4. Open the app

```
http://localhost:4002
```

### Useful commands

```bash
# View logs
docker logs -f diag-pro-app

# Stop
docker compose down

# Rebuild after code changes
docker compose up -d --build

# Remove container + image
docker compose down
docker rmi diag-pro-app:latest
```

---

## Running locally with Flutter

```bash
# Install dependencies
flutter pub get

# Web (Chrome)
flutter run -d chrome

# iOS simulator (macOS only)
flutter run -d ios

# Android emulator
flutter run -d android

# Release web build (output in build/web/)
flutter build web --release
```

---

## Design System

Colors, spacing, and typography come from `lib/app_theme.dart` and mirror the `precision_engineering/DESIGN.md` spec.

| Token | Value | Usage |
|-------|-------|-------|
| `background` | `#0C0E12` | App background |
| `primary` | `#B6C6ED` | CTAs, active states, primary data |
| `primaryContainer` | `#425273` | Active nav item, selected brand card |
| `surfaceContainer` | `#171A20` | Cards and list items |
| `error` | `#FA746F` | FAIL badges, critical alerts |
| `secondary` | `#BEC6DD` | Supporting data, secondary labels |
| `outline` | `#72757F` | Borders, inactive icons |

**Fonts:**
- `Inter` — all UI text, headings, body copy
- `JetBrains Mono` — every telemetry value, timestamp, DTC code, and data label (UPPERCASE)

**Corner radius:** 2–8 px max. Sharp geometry, no pill buttons.

---

## Environment Variables

The app is purely client-side — no backend, no env vars required. All diagnostic data shown is simulated/static for the UI demo.

---

## Ports

| Port | Service |
|------|---------|
| `4002` | Flutter web app (nginx) |