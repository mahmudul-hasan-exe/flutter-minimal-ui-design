# Components & Screen Layouts

## 1. AppBar & Bottom Navigation

- **AppBar**: Flat background matching scaffold, left-aligned bold title
  (`22px`), zero 3-dot overflow menus. Keep only a single Notification Bell
  icon (`IconlyLight.notification` / `IconlyBold.notification` with unread badge)
  on the right that navigates to a dedicated `NotificationsScreen`.
- **Bottom Navigation Bar**: Flat surface (`64px` height) with a `1px` top
  hairline border. Keep 3 to 4 primary destinations maximum, placing
  **Settings** as the rightmost tab (`IconlyLight.setting` / `IconlyBold.setting`).

## 2. Single Unified `MinimalPill` Selector

Reuse one widget (`MinimalPill`) across every screen:
- Home/Overview filter strip
- Catalog/Shelf filter strip
- Workspace/Studio sub-view switchers (instead of nested tab boxes)
- Settings **Light / Dark** and **English / বাংলা** selectors
- Time/interval chips & modal option chips

**Specs**: `20px` border radius, `14px` horizontal & `7.5px` vertical padding,
`12.5px` label, zero border. Active = solid `primaryInk` fill; Inactive =
`surfaceContainerHighest` subtle fill.

## 3. Standard Screen Blueprints

1. **Overview / Home Screen**:
   - Borderless inline context row at top (`IconlyLight` icon + muted text,
     no background box, no status dot)
   - Horizontal scrollable `MinimalPill` strip
   - Centerpiece Hero Card (`16px` radius, `24px` padding, centered visual,
     3-column key metrics separated by `1px` hairlines, full-width primary CTA)
   - Secondary items grouped in one Card (`16px` radius) separated by `1px`
     indented dividers (`indent: 16, endIndent: 16`)
2. **Collection / Catalog Screen**:
   - Top `MinimalPill` filter strip + `IconButton.filledTonal` (`IconlyLight.plus`)
   - Muted count summary line
   - 2-column Bento Grid (`12px` spacing, `16px` card radius, thin `2.5px`
     progress indicator at bottom)
3. **Multi-View Workspace Screen**:
   - Top horizontal `MinimalPill` switcher + clean grouped cards below
4. **Detail & Form Bottom Sheets**:
   - `24px` top corner radius, centered `36x4px` drag handle, `20-22px`
     horizontal padding, borderless subtle-fill inputs (`12px` radius), and
     monochrome progress bars
5. **Settings Screen**:
   - Grouped `16px`-radius cards under subtle section headers housing Language
     `MinimalPill`s, Light/Dark `MinimalPill`s, switches, and data actions
