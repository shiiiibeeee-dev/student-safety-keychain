<div align="center">

<h1>STU-GUARD</h1>
<p><strong>Student Safety Keychain — Open-Source Prototype Scaffold</strong></p>

<p>
  <img src="https://img.shields.io/badge/status-early_scaffold-F59E0B?style=flat-square" alt="Status: Early Scaffold" />
  <img src="https://img.shields.io/badge/firmware-ESP32--S3_PlatformIO-F05A3F?style=flat-square&logo=espressif&logoColor=white" alt="Firmware: ESP32-S3 PlatformIO" />
  <img src="https://img.shields.io/badge/mobile-Flutter_3-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Mobile: Flutter 3" />
  <img src="https://img.shields.io/badge/backend-Node.js_20%2B-339933?style=flat-square&logo=nodedotjs&logoColor=white" alt="Backend: Node.js 20+" />
  <img src="https://img.shields.io/badge/CI-GitHub_Actions-1E293B?style=flat-square&logo=githubactions&logoColor=white" alt="CI: GitHub Actions" />
  <img src="https://img.shields.io/badge/license-MIT-0F172A?style=flat-square" alt="License: MIT" />
</p>

<p>
  <a href="#overview">Overview</a> &bull;
  <a href="#architecture">Architecture</a> &bull;
  <a href="#repository-structure">Repository</a> &bull;
  <a href="#build-engine">CI/CD</a> &bull;
  <a href="#local-setup">Local Setup</a> &bull;
  <a href="#test-mode-api">API</a> &bull;
  <a href="#safety-and-privacy">Safety</a> &bull;
  <a href="#roadmap">Roadmap</a>
</p>

</div>

---

> [!IMPORTANT]
> **Early development scaffold.** This repository is **not** a certified safety product and does not yet provide a production emergency-response service. Do **not** rely on it as the sole means of protection.

## Overview

STU-GUARD is an open-source starter monorepo for prototyping a standalone student safety keychain powered by an **ESP32-S3 + LTE/GNSS** carrier board, a **test-mode Node.js API**, and a **Flutter companion app**.

<table>
  <thead>
    <tr>
      <th align="left">Component</th>
      <th align="left">Stack</th>
      <th align="left">Current State</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong><a href="firmware/">Firmware</a></strong></td>
      <td>ESP32-S3 · PlatformIO · Arduino</td>
      <td>Debounced placeholder SOS button interrupt &amp; status LED in <code>STUGUARD_TEST_MODE=1</code></td>
    </tr>
    <tr>
      <td><strong><a href="backend/">Backend</a></strong></td>
      <td>Node.js <code>&gt;=20</code> · <code>node:http</code></td>
      <td>Zero-dependency test API exposing <code>GET /health</code> and <code>POST /api/emergency/trigger</code></td>
    </tr>
    <tr>
      <td><strong><a href="mobile/">Mobile App</a></strong></td>
      <td>Flutter · Dart <code>&gt;=3.4.0 &lt;4.0.0</code></td>
      <td>Material 3 starter UI shell (<code>#F05A3F</code> theme seed); alerts &amp; pairing not yet wired</td>
    </tr>
  </tbody>
</table>

## Architecture

The device is designed to operate **independently of the student's phone** over cellular LTE/GNSS. Bluetooth is optional for provisioning and diagnostics. Production integrations must use authenticated HTTPS, unique device credentials, least-privilege parent access, and data minimization.

```mermaid
flowchart LR
    SOS["SOS Button (GPIO Input)"] --> MCU["ESP32-S3 + LTE/GNSS"]
    MCU --> LED["Status LED / Driver"]
    BLE["BLE (Optional Provisioning)"] -.-> MCU
    MCU -. "Planned: Authenticated HTTPS" .-> API["Backend API (Node.js)"]
    API -. "Planned: Least-Privilege Alerts" .-> APP["Parent App (Flutter)"]

    classDef hw fill:#FFF1EE,stroke:#F05A3F,stroke-width:1.5px,color:#1E293B;
    classDef svc fill:#EEF2FF,stroke:#334155,stroke-width:1.5px,color:#0F172A;
    class SOS,MCU,LED,BLE hw;
    class API,APP svc;
```

> See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full design note.

## Repository Structure

```text
.
├── .github/workflows/build.yml   # Automated build, test, and artifact pipeline
├── backend/                      # Node.js test-mode HTTP API starter
├── docs/                         # Architecture, wiring, and roadmap notes
├── firmware/                     # ESP32-S3 PlatformIO starter project
├── mobile/                       # Flutter Android/iOS companion app starter
├── CONTRIBUTING.md               # Branching, testing, and PR guidelines
├── LICENSE                       # MIT License
└── SECURITY.md                   # Security reporting and data-handling rules
```

| Path | Description | Docs |
| :--- | :--- | :--- |
| [`firmware/`](firmware/) | ESP32-S3 firmware starter (`esp32-s3-devkitc-1`, `115200` baud) | [`firmware/README.md`](firmware/README.md) |
| [`mobile/`](mobile/) | Flutter Android/iOS companion starter (`stuguard` `v0.1.0+1`) | [`mobile/pubspec.yaml`](mobile/pubspec.yaml) |
| [`backend/`](backend/) | Node.js API starter (`stuguard-backend` `v0.1.0`, port `8080`) | [`backend/README.md`](backend/README.md) |
| [`.github/workflows/`](.github/workflows/build.yml) | Automated CI builds for firmware, backend, Android, and iOS | [`build.yml`](.github/workflows/build.yml) |
| [`docs/`](docs/) | Architecture, wiring guidance, and phased roadmap | [`ARCHITECTURE`](docs/ARCHITECTURE.md) · [`WIRING`](docs/WIRING.md) · [`ROADMAP`](docs/ROADMAP.md) |

## Build Engine

[GitHub Actions](.github/workflows/build.yml) runs on every push to `main`/`master`, every pull request, and manual `workflow_dispatch`:

| Job | Runner | Commands | Artifact |
| :--- | :--- | :--- | :--- |
| **Build ESP32 firmware** | `ubuntu-latest` | `pio run` | `stuguard-firmware` (`firmware.bin`) |
| **Test backend** | `ubuntu-latest` | `npm test` (Node 20) | — |
| **Build Flutter Android APK** | `ubuntu-latest` | `flutter pub get`, `analyze`, `test`, `build apk --debug` | `stuguard-android-debug-apk` (`app-debug.apk`) |
| **Build Flutter iOS simulator app** | `macos-latest` | `flutter pub get`, `analyze`, `test`, `build ios --simulator --no-codesign` | `stuguard-ios-simulator-build` |

> [!TIP]
> To download compiled outputs, open **GitHub → Actions → workflow run → Artifacts**. iOS builds target the simulator without App Store signing.

## Local Setup

### Prerequisites

- **Firmware:** [PlatformIO](https://platformio.org/) CLI or IDE extension
- **Backend:** Node.js `>=20`
- **Mobile:** [Flutter](https://flutter.dev/) stable SDK with Dart `>=3.4.0 <4.0.0` and platform toolchains

### Firmware

```bash
cd firmware
pio run
```

Compiles for `esp32-s3-devkitc-1` with `-D STUGUARD_TEST_MODE=1` and placeholder pin definitions (`SOS_BUTTON_PIN=4`, `STATUS_LED_PIN=5`, `60 ms` debounce).

### Backend

```bash
cd backend
npm test
npm start
```

Starts the HTTP server on `PORT` (defaults to `8080`). No third-party npm packages are required in the starter scaffold (`npm install` is safe to run as dependencies are added).

### Mobile

```bash
cd mobile
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
```

## Test-Mode API

All backend routes run strictly in test mode and never dispatch real alerts or external calls.

| Method | Endpoint | Status | Purpose |
| :--- | :--- | :---: | :--- |
| `GET` | `/health` | `200` | Returns `{ ok: true, service: "stuguard-api", mode: "test" }` |
| `POST` | `/api/emergency/trigger` | `202` | Accepts a synthetic JSON event (`eventType`, default `"SOS"`) and echoes a test-mode acknowledgement |

<details>
<summary><strong>Example curl requests</strong></summary>

```bash
# Health check
curl http://localhost:8080/health

# Synthetic SOS trigger (test mode only)
curl -X POST http://localhost:8080/api/emergency/trigger \
  -H "Content-Type: application/json" \
  -d '{"eventType":"SOS"}'
```

</details>

## Safety and Privacy

> [!WARNING]
> **Hardware warning**
>
> The firmware uses **placeholder GPIO assignments** (`4` and `5`). Confirm the exact development-board schematic and pinout before wiring. Never connect a vibration motor directly to a GPIO — use an appropriate transistor/MOSFET driver (with flyback protection where applicable) and a protected, manufacturer-approved battery/charging circuit. Review [`docs/WIRING.md`](docs/WIRING.md) and have a qualified electronics engineer verify power, battery, and RF design.

> [!CAUTION]
> **Emergency-service warning**
>
> The starter backend creates a **test-mode event only**. It does **not** contact police, **112**, a cyber cell, or any emergency service. Real 112 calls must only be made for genuine emergencies. Any official automated police integration requires written authorization and an approved interface.

> [!NOTE]
> **Privacy and data hygiene**
>
> Use **synthetic test data only**. Never commit student names, phone numbers, GPS histories, SIM identifiers, credentials, Firebase service-account files, or API secrets. See [`SECURITY.md`](SECURITY.md) for private reporting guidance.

## Roadmap

Key milestones from [`docs/ROADMAP.md`](docs/ROADMAP.md) — no production deployment is permitted until electrical, RF, battery, privacy, security, and regulatory reviews are complete.

- [ ] Confirm exact ESP32-S3 + LTE/GNSS board and Indian network compatibility
- [ ] Build and test the board using USB power and synthetic events
- [ ] Validate GNSS outdoors and modem connectivity without contacting emergency services
- [ ] Implement authenticated device-to-cloud communication
- [ ] Build parent app authentication and test notifications
- [ ] Add consent, access controls, retention limits, and audit logging
- [ ] Conduct supervised pilot and independent safety/security review
- [ ] Seek written authorization before any official police-system integration

## Contributing and License

Contributions are welcome — please read [`CONTRIBUTING.md`](CONTRIBUTING.md) before opening a pull request (branch per change, synthetic data only, note the hardware board revision tested, and never test emergency calling against 112).

Released under the [MIT License](LICENSE) · Copyright (c) 2026 STU-GUARD contributors.

<div align="center">
  <sub>Built carefully for open-source prototyping — always test safely in test mode.</sub><br />
  <sub>Created by <a href="https://github.com/shiiiibeeee-dev"><strong>shiiiibeeee-dev</strong></a></sub>
</div>
