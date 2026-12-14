# nawa_mobile_app_ui

A strict, themeable Flutter Design System and UI component library built on the **90/10 rule**: 90% ready-to-use, consistent UI calls with zero hardcoded colors or magic numbers, and 10% optional overrides for rare edge cases.

- **Full Brand Customization:** Pass your app's colors, font family, and border radius once via `NawaBrandConfig`.
- **Light & Dark Mode:** Built-in support for `ThemeMode.light` and `ThemeMode.dark`.
- **RTL & LTR Ready:** Designed for seamless Arabic (RTL) and English (LTR) layouts.
- **Strict Design Tokens:** Standardized spacing (`NawaGap`), sizing (`NawaSize`), and semantic colors.

---

## Screenshots

| Buttons (RTL · Custom Brand) | Inputs & Feedback (RTL) | Layout & Display (RTL) |
| :---: | :---: | :---: |
| <img src="doc/screenshots/buttons_rtl_custom_brand.png" width="260" alt="NawaButton variants and sizes in RTL with custom brand colors" /> | <img src="doc/screenshots/inputs_rtl_light.png" width="260" alt="NawaTextField and feedback buttons in RTL" /> | <img src="doc/screenshots/layout_display_rtl_light.png" width="260" alt="NawaBadge, NawaLoading, and NawaEmptyState in RTL" /> |

| Buttons (LTR · Default Brand) | Layout & Display (LTR) | BottomSheet (LTR) |
| :---: | :---: | :---: |
| <img src="doc/screenshots/buttons_ltr_light.png" width="260" alt="NawaButton variants and sizes in LTR with default Nawa brand" /> | <img src="doc/screenshots/layout_display_ltr_light.png" width="260" alt="NawaBadge, NawaLoading, and NawaEmptyState in LTR" /> | <img src="doc/screenshots/bottom_sheet_ltr_light.png" width="260" alt="NawaBottomSheet with NawaTextField and NawaButton" /> |

---

## Installation

Add `nawa_mobile_app_ui` to your `pubspec.yaml`:

```yaml
dependencies:
  nawa_mobile_app_ui:
    git:
      url: https://github.com/alqazqaziabdulkarim-lang/nawa_mobile_app_ui.git
      ref: v0.1.0
```

---

## Quick Start

Run the package in one line using the default `Nawa` brand configuration:

```dart
import 'package:flutter/material.dart';
import 'package:nawa_mobile_app_ui/nawa_mobile_app_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: NawaTheme.light(),
      darkTheme: NawaTheme.dark(),
      home: const HomeScreen(),
    );
  }
}
```

---

## Customizing Your Brand

Define your app's identity once in `main.dart` using `NawaBrandConfig` and pass it to `NawaTheme`:

```dart
final myBrand = NawaBrandConfig(
  fontFamily: 'Cairo',
  borderRadius: 12.0,
  lightColors: NawaBrandColors.light(
    primary: const Color(0xFF1B6B4A),
    secondary: const Color(0xFFF59E0B),
  ),
  darkColors: NawaBrandColors.dark(
    primary: const Color(0xFF34D399),
    secondary: const Color(0xFFFBBF24),
  ),
);

MaterialApp(
  theme: NawaTheme.light(brand: myBrand),
  darkTheme: NawaTheme.dark(brand: myBrand),
  home: const HomeScreen(),
);
```

---

## Quick Usage Rules

### Buttons (`NawaButton`)
```dart
NawaButton.primary(
  label: 'Save Changes',
  size: NawaSize.md,
  isExpanded: true,
  onPressed: () {},
)

NawaButton.danger(
  label: 'Delete',
  size: NawaSize.sm,
  onPressed: () {},
)
```

### Spacing (`NawaGap`)
```dart
Column(
  children: [
    const Text('Title'),
    const NawaGap.sm(),
    const Text('Subtitle'),
    const NawaGap.md(),
    NawaButton.primary(label: 'Continue', onPressed: () {}),
  ],
)
```

### One-Line Feedback (`NawaContextX`)
```dart
context.showNawaSuccess('Saved successfully');
context.showNawaError('Something went wrong');
context.showNawaInfo('Syncing data...');
```

---

## Available Components

| Component | Purpose |
| :--- | :--- |
| `NawaButton` | Primary, secondary, outline, ghost, and danger buttons with `NawaSize` & layout-safe `isExpanded`. |
| `NawaIconButton` | Compact, theme-aware icon button with optional tooltip. |
| `NawaTextField` | Standardized text input with label, hint, icons, and validation. |
| `NawaCard` | Surface container with consistent border, radius, and padding. |
| `NawaGap` | Standardized spacing widget (`xs`, `sm`, `md`, `lg`, `xl`) for `Column` and `Row`. |
| `NawaBadge` | Semantic status pill (`neutral`, `primary`, `success`, `warning`, `error`, `info`). |
| `NawaDialog` | Theme-aware confirmation dialog (`NawaDialog.confirm`). |
| `NawaBottomSheet` | Modal bottom sheet with automatic `SafeArea` and keyboard handling. |
| `NawaSnackbar` | Floating semantic snackbar (`showNawaSuccess`, `showNawaError`, `showNawaInfo`). |
| `NawaEmptyState` | Standardized empty state view with icon, title, subtitle, and action button. |
| `NawaLoading` | Centered loading indicator with optional message. |

---

## Running the Example App

```bash
cd example
flutter pub get
flutter run
```
