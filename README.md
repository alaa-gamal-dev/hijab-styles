# أنماط لفات الحجاب · Hijab Styles

تطبيق Flutter عربي بالكامل (RTL) لتصفّح أنماط لفات الحجاب وتنسيقاتها، مبني من تصميم واجهة واحد مع الحفاظ على المقاسات والألوان والمسافات.

A complete Arabic RTL Flutter app for browsing hijab wrap styles, rebuilt from a single design screen.

## Download

APK (Android): **https://github.com/alaa-gamal-dev/hijab-styles/releases/latest/download/hijab-styles.apk**

## What is inside

- **Home** — greeting header with avatar and notification/saved buttons, search bar, horizontally scrolling category chips, a 2×2 grid of style cards, four lifestyle shortcuts, and a floating five-item bottom navigation bar.
- **Style details** — hero illustration, tag, duration, description, step-by-step instructions and a save action.
- **Collections** — all styles or a single category, plus full-text search.
- **Saved** — the styles the user bookmarked.
- **Lifestyle tools** — skin care routine, fabric care, colour palette and outfit styling.
- **Profile** — avatar, saved count and settings rows.

Every section opens with a smooth fade + slide transition.

## Design system

The layout is authored on a 390 × 842 reference grid and multiplied by `screenWidth / 390`, so proportions, spacing and type scale stay identical on every phone size. Values were measured from the source design:

| Token | Value |
| --- | --- |
| Page background | lavender → warm white vertical gradient |
| Deep plum (chips, nav, buttons) | `#6B4A63` |
| Dark card body / inner | `#97738D` / `#6D4663` |
| Light card body / inner | `#E7DEF1` / `#D2C4EC` |
| Page padding | 22 |
| Card | 164.5 × 157.6, radius 20 |
| Grid gaps | 17 horizontal, 29 vertical |
| Lifestyle tile | 79.6 × 76, radius 16 |
| Bottom nav | 62 high, active pill 72 × 46 |
| Fonts | Baloo Bhaijaan 2 (titles) + Cairo (body), bundled |

## Assets

All artwork is AI generated and lives in `assets/images` and `assets/icons`:

- four character illustrations, one per style (silk, chiffon, cotton, turban)
- thirteen PNG icons (bell, bookmark, search, filter, clock, person, compass, scissors, home, and the four pastel lifestyle icons)
- the monochrome icons are stored as black-on-transparent masks and tinted at runtime

## Build

```bash
flutter pub get
flutter run                 # phone or emulator
flutter build apk --release # release APK
flutter build web --release # web build
```

The GitHub Actions workflow in `.github/workflows/release-apk.yml` builds the release APK on every push to `main` and publishes it as a release asset.
