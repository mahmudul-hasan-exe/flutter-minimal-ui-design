---
name: flutter-minimal-ui-design
description: >-
  Clean Monochrome Editorial & Bento Minimal UI design system for Flutter
  Material 3 apps in any language. Use when designing, building, or refactoring
  Flutter screens, light/dark themes, MinimalPill controls, Bento grids, bottom
  sheets, Dart 3.13+ safe Iconly wrappers, Google Fonts typography (Plus Jakarta
  Sans default, swappable to any script), and optional strict bilingual parity
  (includes EN/BN reference). Do not use for web-only React/CSS styling,
  Cupertino-only apps, or heavy glassmorphic/3D UIs.
license: MIT
compatibility: >-
  Works with any Agent Skills compatible coding agent (Claude Code, Cursor,
  Codex CLI, Gemini CLI, VS Code Copilot, Antigravity). Pure markdown and Dart
  reference skill; no external runtime or CLI installation required.
metadata:
  author: SoftSync Agency
  version: "1.0.0"
---

# Flutter Minimal UI Design

Apply a strict **"Clean Monochrome Editorial & Bento Minimal"** UI architecture
across every screen of a Flutter application so all views, controls, cards,
typography, icons, and languages feel unified and clutter-free.

## Dependencies

Ensure `pubspec.yaml` includes:

```yaml
dependencies:
  google_fonts: ^6.2.1 # or latest compatible (tested up to 9.x)
  iconly: ^1.0.1
```

> **Dart 3.x / Flutter 3.13+ Note for `iconly: 1.0.1`**: Because `IconData` is a
> `final` class in modern Dart, `package:iconly/iconly.dart` fails to compile in
> Dart 3+. Wrap `IconlyLight` and `IconlyBold` glyphs directly using
> `IconData(codePoint, fontFamily: ..., fontPackage: 'iconly')` as shown in
> [examples/iconly_icons.dart](./examples/iconly_icons.dart).

## Design System Workflow

1. **Configure Monochrome Theme & Fonts**:
   Read [references/design-tokens.md](./references/design-tokens.md) and copy
   the dual Light/Dark monochrome palette, `0` elevation cards, `1px` hairlines,
   and `Plus Jakarta Sans` (English) + `Hind Siliguri` (Bangla) `AppTheme` from
   [examples/app_theme.dart](./examples/app_theme.dart).
2. **Enforce Iconly & Uniform Geometry**:
   Use `IconlyLight` (`18-21px`) for default UI/metadata icons and `IconlyBold`
   exclusively for active bottom navigation destinations and unread notification
   badges. Any custom vector thumbnails or illustrations must share one uniform
   shape, stroke weight (`1.4px`), and layout structure—varying only by accent
   tint color.
3. **Apply Unified Screen & Component Patterns**:
   Read [references/components-and-layouts.md](./references/components-and-layouts.md)
   and reuse [examples/minimal_pill.dart](./examples/minimal_pill.dart) for every
   filter chip, sub-view switcher, Light/Dark selector, English/Bangla toggle,
   and time/interval pill across the entire app.
4. **Enforce Strict English & Bangla Isolation**:
   Follow [references/bilingual-en-bn.md](./references/bilingual-en-bn.md) to
   guarantee 1-to-1 semantic parity, localized digits (`০-৯`), localized units,
   and zero cross-language leakage.

## Verification Checklist

Before finishing any UI implementation or refactor:

1. Run `flutter pub get` and `dart analyze` (ensure `0` errors/warnings).
2. Check every screen in both **Light** and **Dark** modes and both **English**
   and **বাংলা** modes:
   - Zero drop shadows (`elevation: 0`), zero boxed status banners/dots on
     inline context rows, and zero 3-dot AppBar overflow menus.
   - All pill selectors use the same `MinimalPill` widget (`20px` radius).
   - No English units/digits (`0-9`, `ml`, `h`, `AM/PM`) leak into Bangla mode,
     and no Bangla text leaks into English mode.
3. Run `flutter test` with `GoogleFonts.config.allowRuntimeFetching = false` in
   `setUpAll` to verify widget rendering and bilingual parity.
