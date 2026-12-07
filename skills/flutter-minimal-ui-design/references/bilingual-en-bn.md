# Strict Bilingual System (English + Bangla)

## 1. 1-to-1 Semantic Parity

Every label, category, button, empty state, validation error, and timestamp
must convey the exact same information in both English and Bangla:
- **Correct**: `Office / Varsity` ↔ `অফিস / ভার্সিটি`
- **Wrong**: `Office` ↔ `অফিস / ভার্সিটি` (never truncate one language differently)

## 2. Zero Cross-Language Leakage

When **Bangla (`বাংলা`)** is active:
- Convert all ASCII digits `0-9` to Bengali digits `০-৯` via a helper
  (`tr.digits(...)`).
- Localize all units and indicators:
  - `°C` -> `°সে.`
  - `ml` -> `মি.লি.`
  - `h` -> `ঘণ্টা`
  - `% RH` / `Humidity` -> `% আর্দ্রতা`
  - `sprays` -> `স্প্রে`
  - `AM` / `PM` -> `সকাল` / `দুপুর` / `সন্ধ্যা` / `রাত`
  - Relative time (`Just now`, `5m ago`, `2h ago`) -> `এইমাত্র`, `৫ মি. আগে`, `২ ঘণ্টা আগে`
- Localize known city/area names and stored log/notification titles using dual
  fields (`titleEn`/`titleBn`, `bodyEn`/`bodyBn`) or key-based lookups rather than
  persisting raw translated strings.

When **English** is active:
- Ensure zero Bangla text, digits, or phrases ever appear in UI labels,
  dialogs, snackbars, logs, or notifications.
