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

## الأنماط والمصادر · Styles and sources

Eighteen wraps, each a recognised method with a published origin. No two are the same wrap under a different name.

| # | النمط | Method | المصدر |
| --- | --- | --- | --- |
| 1 | لفة تركية | Turkish square scarf over an undercap, pinned at the sides | [Wikipedia — Types of hijab](https://en.wikipedia.org/wiki/Types_of_hijab) · [Modefa / Armine square hijab](https://www.mymodefa.com/pages/how-to-tie-a-silk-hijab) |
| 2 | أميرة (قطعتان) | al-Amira two-piece cap and tube | [Wikipedia — Types of hijab](https://en.wikipedia.org/wiki/Types_of_hijab) · [wikiHow](https://www.wikihow.com/Put-On-a-Hijab) |
| 3 | شيلة خليجية | Khaleeji shayla, long rectangle draped behind | [Uluwia — How to wear a sheila](https://uluwia.com/blog/how-to-wear-a-sheila) |
| 4 | لفة مصرية | Egyptian cotton wrap, no pins, ends tucked into the top | [Emma — لفات حجاب مصرية](https://youremma.com/en-ma/blogs/news/%D8%A3%D9%81%D8%B6%D9%84-5-%D9%84%D9%81%D8%A7%D8%AA-%D8%AD%D8%AC%D8%A7%D8%A8-%D9%85%D8%B5%D8%B1%D9%8A%D8%A9) |
| 5 | لفة مغربية | Moroccan two-scarf wrap, end lifted over the crown | [Princesse Foulard](https://www.princessefoulard.com/blog/hijab/nouer-foulard-marocain/) |
| 6 | توربان | Turban, two scarves knotted at the crown | [Muskajahan turban tutorial](https://muskajahan.com/2015/06/quick-and-simple-turban-hijab-tutorial-hijab-fashion-blog/) |
| 7 | مربع مطوي | Square folded to a triangle, corners crossed and pinned behind | [wikiHow](https://www.wikihow.com/Put-On-a-Hijab) · [Um Anas](https://umanas.ca/how-to-tie-square-hijab/) |
| 8 | جيرسي بلا دبابيس | Jersey no-pin wrap, end tucked into the top | [Haute Hijab](https://blog.hautehijab.com/post/3-hijab-styles-guide-step-by-step-with-pictures) |
| 9 | بشمينا | Pashmina drape, inner cap and magnet under the chin | [Harraku](https://harraku.com/en/blogs/news/tutorial-hijab-pashmina) |
| 10 | حجاب عروس | Bridal hijab with raised volume and a pinned necklace | [Silq Rose](https://silqrose.com/how-to-style-your-bridal-hijab/) |
| 11 | نقاب نصفي | Half niqab, ties behind the head | [Veil & Virtue](https://veilandvirtue.com/blogs/blog/the-niqab-guide) · [Wikipedia — Niqab](https://en.wikipedia.org/wiki/Niqab) |
| 12 | نقاب خليجي | Single-layer Gulf niqab, forehead band and eye slit | [Veil & Virtue](https://veilandvirtue.com/blogs/blog/the-niqab-guide) |
| 13 | نقاب سعودي | Saudi niqab with a stiffened forehead band | [Uluwia — Types of niqab](https://uluwia.com/blog/niqab-types-explained) |
| 14 | نقاب بطبقتين | Two-layer niqab with a sheer eye veil | [Veil & Virtue](https://veilandvirtue.com/blogs/blog/the-niqab-guide) |
| 15 | نقاب فراشة | Butterfly niqab, wide panel standing off the cheeks | [Miraal Abayas](https://miraalabayas.com/blogs/miraal-fashion-journal-abaya-hijab-trends/niqab-styles-for-women) |
| 16 | نقاب بفلاب | Flap niqab, upper flap lifted or dropped | [Miraal Abayas](https://miraalabayas.com/blogs/miraal-fashion-journal-abaya-hijab-trends/niqab-styles-for-women) |
| 17 | نقاب عين واحدة | One-slit niqab | [Wikipedia — Niqab](https://en.wikipedia.org/wiki/Niqab) · [Adwa](https://adawbrand.com/blog/%D8%A3%D9%86%D9%88%D8%A7%D8%B9-%D8%A7%D9%84%D9%86%D9%82%D8%A7%D8%A8/a-1034646863) |
| 18 | نقاب مثلث | Triangular niqab, point at the nose bridge | [Adwa](https://adawbrand.com/blog/%D8%A3%D9%86%D9%88%D8%A7%D8%B9-%D8%A7%D9%84%D9%86%D9%82%D8%A7%D8%A8/a-1034646863) |

Each style carries its own illustrated steps: `assets/images/styles/<id>_cover.jpg` plus `<id>_1.jpg` … `<id>_5.jpg`, all drawn in the app's flat illustration style with the same character.
