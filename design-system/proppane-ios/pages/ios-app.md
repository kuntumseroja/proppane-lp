# iOS App Override — Proppane

> Overrides `MASTER.md` for the native iOS owner app.
> User request: crystal glass + signature iOS design. UI UX Pro Max style search matched **Liquid Glass**.

## Direction

- Platform material: Apple Liquid Glass on navigation and controls only
- Content layer: readable cards and lists, not glass-on-glass
- Type: SF Pro / system Dynamic Type (signature iOS), not Inter or Cinzel
- Brand: keep Proppane teal from the landing page (`#0F766E` / `#14B8A6`)
- Language: Bahasa Indonesia
- Pattern: tabbed owner console, not a marketing landing page

## Color

| Role | Hex |
|------|-----|
| Primary | `#0F766E` |
| Secondary | `#14B8A6` |
| Ink | `#141C24` |
| Background wash | `#E6EBF0` → `#D5DDE6` |
| Waiting / gold | `#B45309` |
| Destructive | `#DC2626` |

## Layout

- `TabView` with 4 tabs: Hari ini, Keputusan, Tangkapan, Aturan
- `NavigationStack` per tab
- Touch targets ≥ 44pt
- Safe areas respected
- SF Symbols only, no emoji icons

## Glass rules

- Use system Liquid Glass for tab bar, toolbars, and floating actions
- Keep capture amounts and chat text on opaque/content surfaces
- Honor Reduce Transparency and Reduce Motion
