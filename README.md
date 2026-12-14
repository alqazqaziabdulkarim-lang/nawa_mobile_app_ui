# nawa_mobile_app_ui

نظام تصميم (Design System) ومكتبة مكونات واجهة مستخدم احترافية وقابلة للتخصيص بالكامل لتطبيقات Flutter.

## المميزات
- **تخصيص كامل للهوية:** مرّر ألوان تطبيقك والخط فقط عبر `NawaBrandConfig`، وتتأقلم جميع المكونات تلقائياً.
- **دعم الوضع الفاتح والداكن:** دعم مدمج لـ Light Mode و Dark Mode.
- **رموز تصميم موحدة (Tokens):** مسافات، زوايا، ظلال، وخطوط متناسقة.
- **مكونات جاهزة:** أزرار، بطاقات، حقول إدخال، شارات حالة، وحالات فراغ وتحميل.

## طريقة الاستخدام في أي تطبيق

### 1. أضف الحزمة في `pubspec.yaml`:
```yaml
dependencies:
  nawa_mobile_app_ui:
    git:
      url: https://github.com/YOUR_ORG/nawa_mobile_app_ui.git
      ref: v1.0.0
```

### 2. عرّف هوية التطبيق:
```dart
import 'package:flutter/material.dart';
import 'package:nawa_mobile_app_ui/nawa_mobile_app_ui.dart';

final myBrand = NawaBrandConfig(
  fontFamily: 'Cairo',
  lightColors: NawaBrandColors.light(
    primary: const Color(0xFF146847),
    secondary: const Color(0xFF4CAF85),
  ),
  darkColors: NawaBrandColors.dark(
    primary: const Color(0xFF2ECC71),
    secondary: const Color(0xFF4CAF85),
  ),
);
```

### 3. مرّرها إلى `MaterialApp`:
```dart
MaterialApp(
  theme: NawaTheme.light(myBrand),
  darkTheme: NawaTheme.dark(myBrand),
  home: const HomePage(),
);
```
