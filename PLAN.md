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

---

## Remaining steps

---

### Step 2 — App navigation shell

**File:** `ContentView.swift`

Wire up the top-level navigation flow using `NavigationStack`. The app has a linear flow:

```
PermissionsView → StartLocationView → RoutePreferencesView → RouteGenerationView → RouteResultsView → RouteDetailView
```

- Inject `LocationViewModel` and `RouteViewModel` as `@State` at the root and pass down.
- Use a `NavigationStack` with a `NavigationPath` or enum-driven destination.
- `ContentView` should show `PermissionsView` when `locationViewModel.authorizationStatus == .notDetermined`, otherwise `StartLocationView`.

**Done when:** App launches, shows `PermissionsView` stub, and tapping through stubs navigates the full flow without crashing.

---

### Step 3 — Permissions modal

**File:** `Views/Permissions/PermissionsView.swift`

**What to build:**
- Full-screen modal, not a sheet.
- Atlas Obscura tone: trustworthy, exploratory — not a legal disclaimer.
- Content: app icon or map graphic at top, 2–3 line explanation ("We need your location to build a route from where you are."), single CTA button ("Allow Location").
- On tap: call `locationViewModel.requestPermission()`.
- After permission is granted (`authorizationStatus == .authorizedWhenInUse`), parent `ContentView` transitions to `StartLocationView`.

**Design constraints:**
- Background: `BrandColors.surface`
- CTA button: `BrandColors.primary` fill, `BrandColors.surface` label
- Body text: `BrandColors.onSurface`
- No system permission alert language in the UI copy — iOS will show the system alert on top.

**Done when:** App launches → permissions modal appears → tapping "Allow Location" triggers system permission prompt → after granting, app moves to StartLocationView.

---

### Step 4 — Start Location screen

**File:** `Views/StartLocation/StartLocationView.swift`

**What to build:**
- Full-screen `Map` (MapKit `Map` view, iOS 17 API).
- Draggable pin centered on `startLocation.coordinate`.
- Location label below the pin (e.g. "Times Square" or a geocoded address).
- Bottom sheet or card with a "Continue" button.
- Dragging the pin updates `startLocation.coordinate`.

**Implementation notes:**
- Use `@State var cameraPosition: MapCameraPosition` initialized from `startLocation.coordinate`.
- For the draggable pin, use a `ZStack` with a `Map` underneath and a centered pin overlay — move the pin by tracking drag gesture offset, then reverse-geocode on drag end using `CLGeocoder`.
- Pass the updated `StartLocation` to `onContinue` callback on "Continue" tap.

**Design constraints:**
- Map should be edge-to-edge (ignore safe area).
- "Continue" card: `BrandColors.surface` background, `BrandColors.primary` button.
- Pin color: `BrandColors.accent` (warm amber).

**Done when:** Map shows current location, pin is draggable, "Continue" navigates to RoutePreferencesView.

---

### Step 5 — Route Preferences screen

**Files:** `Views/RoutePreferences/RoutePreferencesView.swift`, `Views/RoutePreferences/MoodCard.swift`

**What to build:**

**Distance row:**
- Label: `"8 km • ~45 min"` (computed from `RoutePreferences.distanceKm` and `estimatedMinutes`).
- `Slider(value: $preferences.distanceKm, in: 3...15, step: 0.5)`.

**Mood section:**
- Three `MoodCard` views in an `HStack`.
- Each card: mood name (large), tagline (small), selection border.
- Tapping a card sets `preferences.mood`.

**MoodCard design:**
- Unselected: `BrandColors.surface` background, `BrandColors.secondary` border.
- Selected: `BrandColors.primary` background, `BrandColors.surface` text.
- Rounded corners (12pt), comfortable padding.

**"Generate Routes" button:**
- Full-width, `BrandColors.primary` fill.
- On tap: call `routeViewModel.generateRoutes()` then navigate to `RouteGenerationView`.

**Done when:** User can adjust distance and select a mood; tapping "Generate Routes" triggers the ViewModel and navigates forward.

---

### Step 6 — Route generation loading screen

**File:** `Views/RouteGeneration/RouteGenerationView.swift`

**What to build:**
- Full-screen map (same as Start Location, centered on `startLocation`).
- Animated route trace: draw 3 `MKPolyline`-style paths that animate onto the map one by one using a stroke animation or `trim` effect.
- Subtle pulsing indicator (not a spinner).
- Copy: "Finding your route…" in editorial type.

**Implementation notes:**
- Use `withAnimation(.easeInOut(duration: 1.2).repeatForever())` on path trim.
- Observe `routeViewModel.isGenerating` — when it flips to `false`, navigate to `RouteResultsView`.
- For prototype, animate 3 placeholder `[CLLocationCoordinate2D]` arcs — real waypoints come later.

**Done when:** Loading screen appears with animated map traces, then auto-navigates to RouteResultsView after 2 seconds.

---

### Step 7 — Route Results screen

**Files:** `Views/RouteResults/RouteResultsView.swift`, `Views/RouteResults/RouteCandidateCard.swift`

**What to build:**

`RouteResultsView`:
- `ScrollView` with a `VStack` of `RouteCandidateCard`s.
- Sticky header: "3 routes from [location label]" in editorial type.
- Tapping a card calls `routeViewModel.select(candidate)` and navigates to `RouteDetailView`.

`RouteCandidateCard`:
- Route name (headline).
- Distance + estimated time (secondary label).
- One-line summary.
- Tags row: small pill labels (`BrandColors.secondary` background).
- Map thumbnail: a small static `Map` snapshot centered on `startLocation` — use `MapCameraPosition.region` with a tight span. Keep it non-interactive.
- Card background: `BrandColors.surface`, corner radius 16, subtle shadow.

**Done when:** 3 mock route cards render correctly; tapping one navigates to RouteDetailView.

---

### Step 8 — Route Detail screen

**Files:** `Views/RouteDetail/RouteDetailView.swift`, `Views/RouteDetail/PointOfInterestCard.swift`

**What to build:**

`RouteDetailView`:
- Large `Map` (top ~55% of screen), edge-to-edge, showing the selected route's region.
- Route name + stats row (distance, time) overlaid at the bottom of the map.
- Scrollable bottom section:
  - "What you'll pass" header — this is the emotional center of the screen.
  - Vertical list of `PointOfInterestCard`s.
- "Start Run" button fixed at the bottom (`BrandColors.accent` fill — this is the one high-energy moment in the app).

`PointOfInterestCard`:
- Horizontal layout: placeholder image thumbnail (60×60, `BrandColors.secondary` fill) on the left.
- Right: POI name (headline), description (2-line caption).
- `BrandColors.surface` background, subtle divider between items.

**Done when:** Route detail renders with map, stats, and "What you'll pass" list of POIs. "Start Run" button is visible but can be a no-op for prototype.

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
