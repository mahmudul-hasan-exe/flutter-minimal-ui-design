# Design Tokens & Typography

## 1. Color Palette (Zero Visual Clutter)

| Token | Light Mode (Default) | Dark Mode | Usage |
| :--- | :--- | :--- | :--- |
| `scaffoldBg` | `#FAFAFA` | `#0F1115` | Page background |
| `surface` | `#FFFFFF` | `#171A21` | Cards, sheets, bottom bar |
| `subtleFill` | `#F3F4F6` | `#212630` | Inactive pills, inputs, metric cells |
| `hairlineBorder` | `#E5E7EB` | `#282E3A` | `1px` card borders & dividers |
| `primaryInk` | `#111827` | `#F9FAFB` | Headings, active pills, primary CTA |
| `mutedInk` | `#6B7280` | `#9CA3AF` | Subtitles, metadata, inactive tabs |

### Restraint Rules

- Set `elevation: 0` on AppBar, Cards, Buttons, and NavigationBar.
- Never put drop shadows, neon/gold borders, or decorative gradients on cards.
- Primary CTA buttons use solid `primaryInk` fill with contrasting `onPrimary`
  text (`12px` radius, `14px` vertical padding).
- Secondary buttons use a `1px` hairline border (`12px` radius).

## 2. Typography

- **English**: `Plus Jakarta Sans` (`GoogleFonts.plusJakartaSans`)
- **Bangla (`বাংলা`)**: `Hind Siliguri` (`GoogleFonts.hindSiliguri`)
- Always include `Hind Siliguri` in `fontFamilyFallback` so mixed proper nouns
  never fall back to mismatched system fonts.
- Pre-register weights (`w400`, `w500`, `w600`, `w700`) inside `AppTheme.build`
  so switching languages or weights renders smoothly.
