# Peerzada Mubasher — Mobile Systems Portfolio

A cross-platform **Flutter** portfolio (Web, Android & iOS) crafted for **Peerzada Mubasher — Senior Flutter & Mobile Software Engineer**, built with **MVVM architecture**, **`provider`**, and **`go_router`**.

Instead of a static brochure, the portfolio is designed as an interactive **Mobile Systems Workbench** — featuring a `Ctrl+K` / `⌘K` Command Palette, a live Offline-First GIS Sync Simulator, an interactive Hardware Security (PKCS#11 & Blockchain QR) pipeline inspector, and custom Flutter-rendered mobile app mockups.

---

## Highlights

- **Distinctive Engineering Workbench UI**:
  - Blueprint coordinate grid backdrop, `JetBrains Mono` technical telemetry accents, `Manrope` display headings, and `Inter` body typography.
  - **Quick Command Palette (`Ctrl+K` / `⌘K`)** to jump to any route, open case studies, download CV, copy email, or visit LinkedIn.
  - **Interactive Engineering Workbench**:
    - *Offline-First GIS Sync Simulator* — toggle connectivity (`ONLINE` ↔ `OFFLINE`), queue local SQLite field records, and watch automatic sync flush to GeoServer.
    - *Crypto & Hardware Security Inspector* — step through USB-C PKCS#11 hardware signing and Blockchain QR verification stages.
  - **IDE-Style Desktop Status Bar** displaying active branch, route path, architecture stack, and availability status.
  - **Fully Selectable Text** globally via `SelectionArea`.
- **Clean MVVM Architecture with `provider` & `go_router`**:
  - Unidirectional separation between `data/` (models + repository contract), `viewmodels/` (`ChangeNotifier`), and `views/`.
  - Declarative `ShellRoute` navigation supporting deep links (`/`, `/projects`, `/projects/:slug`, `/about`, `/experience`, `/contact`).
- **Custom Brand App & Web Icons**:
  - Bespoke `<PM/>` dark navy + violet-to-cyan icon installed across `assets/icons/app_icon.png`, Web (`favicon.png`, PWA maskable icons), Android (`mipmap-*`), and iOS (`AppIcon.appiconset`).

---

## Featured Production Projects

| # | Project | Domain / Client | Store / Availability |
|---|---|---|---|
| `01` | **AP DigiVerify** | Government of Andhra Pradesh (RTGS) — QR & Blockchain verification | [Google Play](https://play.google.com/store/apps/details?id=com.rtgs.ap_digi_verify) · [App Store](https://apps.apple.com/in/app/ap-digiverify/id6752564540) |
| `02` | **RECAP4NDC (FMPS)** | Gujarat Forest Department & GIZ — Offline-first GIS & NDVI patrol | [Google Play](https://play.google.com/store/apps/details?id=com.gujfd.recap4ndc) · [App Store](https://apps.apple.com/us/app/fmps/id6799890322) |
| `03` | **I Am Still Alive** | US-based Oncology Platform — RBAC & real-time patient-provider chat | [Google Play](https://play.google.com/store/apps/details?id=org.iamstillalive.app) · [App Store](https://apps.apple.com/in/app/i-am-still-alive/id6752023048) |
| `04` | **DSC Token SDK** | Enterprise / e-Governance — USB Type-C & PKCS#11 hardware signing | Technical Case Study |
| `05` | **GIS Survey Applications** | Multi-domain dynamic offline survey suite (8 configurable question types) | Multiple Deployments |

---

## Project Structure

```text
lib/
├── core/
│   ├── constants/        # Breakpoints, route constants, CV & social URLs
│   ├── router/           # GoRouter declarative routes & ShellRoute
│   ├── theme/            # Color tokens (AppColors) & ThemeData (AppTheme)
│   └── utils/            # Responsive layout helpers & safe URL/clipboard helpers
├── data/
│   ├── models/           # ProjectModel, ProfileModel, SkillCategoryModel, ExperienceModel
│   └── repositories/     # PortfolioRepository contract + LocalPortfolioRepository
├── viewmodels/           # ChangeNotifier ViewModels (Home, Projects, About, Experience, Contact)
├── views/
│   ├── shell/            # PortfolioShell (Top Nav, Ctrl+K, Mobile Drawer/BottomNav, IDE Status Bar)
│   ├── home/             # Hero, Phone Showcase, Featured Projects, Interactive Workbench, Skills, CTA
│   ├── projects/         # Filterable/searchable catalog & full Case Study detail template
│   ├── about/            # Split profile card, philosophy & Technical Arsenal
│   ├── experience/       # Vertical career & education timeline
│   └── contact/          # Direct channels, CV download & validated inquiry form
├── shared/
│   └── widgets/          # CommandPalette, PhoneMockups, ProjectCard, TechGridBackground, Buttons
└── main.dart             # MultiProvider DI + MaterialApp.router + global SelectionArea
```

---

## Tech Stack

- **Framework**: Flutter 3.x (Dart 3)
- **Architecture**: MVVM (Model–View–ViewModel) + Repository Pattern
- **State Management**: [`provider`](https://pub.dev/packages/provider)
- **Navigation**: [`go_router`](https://pub.dev/packages/go_router)
- **Typography**: [`google_fonts`](https://pub.dev/packages/google_fonts) (`Manrope`, `Inter`, `JetBrains Mono`)
- **External Links**: [`url_launcher`](https://pub.dev/packages/url_launcher)

---

## Getting Started

### Prerequisites
- Flutter SDK `>= 3.38.0` (Dart `>= 3.10.0`)

### Install Dependencies
```bash
flutter pub get
```

### Run Locally
```bash
# Web (Chrome)
flutter run -d chrome

# Android / iOS (connected device or emulator)
flutter run
```

### Production Builds
```bash
# Web release bundle (outputs to build/web)
flutter build web --release

# Android APK / App Bundle
flutter build appbundle --release

# iOS (macOS + Xcode required)
flutter build ios --release
```

---

## Contact & Resume

- **Email**: [pzdmubi@gmail.com](mailto:pzdmubi@gmail.com)
- **LinkedIn**: [linkedin.com/in/peerzada-mubasher](https://linkedin.com/in/peerzada-mubasher)
- **Resume / CV**: [Download CV (Google Drive)](https://drive.google.com/file/d/1tAY0JQqPfkPFV0yOkzOL3sL2c3ta0lRB/view?usp=drive_link)
