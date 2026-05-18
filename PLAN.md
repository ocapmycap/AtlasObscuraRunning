# Development Plan — Start From Here

This document is the authoritative build guide for the Start From Here iOS prototype. Work through steps in order. Each step is self-contained and ends with a clear done condition.

Before starting any step, read `PROJECT.md` for domain vocabulary and `HANDOFF.md` for current session state.

---

## Completed

| Step | What was done |
| ---- | ------------- |
| Brand colors | `BrandColors.swift` — 5 roles (primary, secondary, accent, surface, onSurface), light + dark, HSB values anchored to Atlas Obscura green (H: 0.454) |
| Data models | `Models/` — `RouteMood`, `RoutePreferences`, `RouteCandidate`, `PointOfInterest`, `StartLocation` |
| Mock data | `MockData/MockRoutes.swift` — 3 `RouteCandidate`s, 5 `PointOfInterest`s, NYC `StartLocation` |
| ViewModels | `LocationViewModel` (CLLocationManager + @Observable), `RouteViewModel` (generateRoutes with 2s mock delay) |
| View stubs | All 9 view files created as compilable stubs with `// TODO` bodies |
| Xcode project wired | All `Models/`, `MockData/`, `ViewModels/`, `Views/`, `BrandColors.swift` added to target; `Cmd+B` clean |
| Step 2 | Navigation shell — `AppRoute` enum, `NavigationStack`, `LocationViewModel` + `RouteViewModel` injected at root |
| Step 3 | `PermissionsView` — full-screen, Atlas Obscura tone, reactive on `CLAuthorizationStatus` |
| Step 4 | `StartLocationView` — edge-to-edge Map, draggable pin, `Geocoding` protocol, `MapKitGeocoder` (MKLocalSearch), bottom Continue card. `StartLocationViewModel` TDD cycles 11–15. |
| Step 5 | `RoutePreferencesView` + `MoodCard` — distance slider, 3 mood cards, Generate Routes CTA. `RoutePreferences.distanceLabel` TDD cycles 16–18. |
| Step 6 | `RouteGenerationView` — full-screen Map, sonar pulsing indicator, "Finding your route…" glass card, auto-advances on `generationState == .ready` |
| Step 7 | `RouteResultsView` + `RouteCandidateCard` — editorial header, `LazyVStack` of cards with non-interactive map thumbnail, tag pills, back navigation |
| Step 8 | `RouteDetailView` + `PointOfInterestCard` — GeometryReader 55/45 map/scroll split, edge-to-edge Map, gradient stats overlay, "What you'll pass" list, Start Run CTA pinned via `safeAreaInset` |

---

## Remaining steps

---

### Step 9 — End-to-end smoke test

Walk the full flow on device or simulator:

1. Launch → Permissions modal appears.
2. Grant location → Start Location map appears, pin on current location.
3. Drag pin → label updates.
4. Tap Continue → Route Preferences.
5. Adjust slider, select mood.
6. Tap Generate Routes → loading animation plays → auto-advances.
7. Three route cards appear → tap one.
8. Route Detail appears with map, stats, WhatYoullPass list, Start Run button.

Fix any navigation dead-ends or layout breaks found during this pass.

**Done when:** Full flow is walkable without crashes or stuck screens.

---

## Design system quick reference

```swift
// In any View:
@Environment(\.colorScheme) var colorScheme

// Usage:
BrandColors.primary(colorScheme)
BrandColors.secondary(colorScheme)
BrandColors.accent(colorScheme)
BrandColors.surface(colorScheme)
BrandColors.onSurface(colorScheme)
```

**General rules:**
- `primary` — buttons, active nav, key chrome
- `secondary` — tags, dividers, inactive states
- `accent` — single high-energy CTA per screen (Start Run, Generate Routes)
- `surface` — all card/sheet backgrounds
- `onSurface` — all body text and icons

---

## Domain vocabulary

| Term | Meaning |
| ---- | ------- |
| `RunningLoop` | Circular route starting and ending at the same point |
| `StartLocation` | User's GPS position or manually dragged pin |
| `RouteMood` | Efficient / Green / Waterfront |
| `RouteCandidate` | One of 3 generated route options |
| `RoutePreferences` | Distance + RouteMood chosen by the user |
| `PointOfInterest` | Atlas Obscura–style notable place along a route |
| `WhatYoullPass` | The ordered list of POIs on a selected RouteCandidate |
