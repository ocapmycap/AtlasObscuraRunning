# Style Guide

<!-- Visual and code style conventions for Start From Here. -->
<!-- Update this file whenever a new convention is established. -->

---

## Code style

| Topic | Convention |
| ----- | ---------- |
| Language | Swift |
| Formatting | Swift default (Xcode auto-indent) |
| Naming | camelCase for properties/functions, PascalCase for types |
| Architecture | SwiftUI + ViewModels; no UIKit unless forced by a framework |
| Comments | Write comments only when the WHY is non-obvious. Avoid restating what the code does. |

---

## UI / Design system

The app's visual tone: editorial, cartographic, warm, understated. Not a fitness dashboard — closer to a premium travel publication.

| Topic | Value |
| ----- | ----- |
| Primary color | Atlas Obscura forest green — H: 0.454, S: 0.710, B: 0.365 (RGB 0.106 / 0.365 / 0.294) |
| Accent color  | Warm amber — H: 0.085, S: 0.700, B: 0.880 |
| Font (body) | Readable editorial typeface (TBD — consider Georgia or a humanist sans) |
| Font (mono) | N/A |
| Component library | Native SwiftUI — no third-party UI library |
| Map style | Understated/muted map tiles; route should stand out clearly |
| Mode | Light default. No dark mode in prototype. |
| Tone keywords | Cartographic, editorial, warm, exploratory, trustworthy, early-morning city |

### What to avoid

- Neon or saturated athletic gradients
- Dense metric dashboards
- Gamification UI (streaks, badges, leaderboards)
- Generic spinners — prefer animated route traces for loading states

---

## Commit message format

```
<type>: <message title>
```

Types: `feat`, `fix`, `chore`, `docs`, `refactor`, `test`

No ticks or single quotes in commit messages. No promotional text.
