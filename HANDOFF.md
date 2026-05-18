# Handoff — 2026-05-17

## Branch: `initialization`

---

## Current state

All 9 steps complete. App is demo-ready. Full flow is built and polished: Permissions → Start Location → Route Preferences → Route Generation → Route Results → Route Detail. 18 tests, all green.

---

## What was completed this session

| Item | Status |
| ---- | ------ |
| Claude Code docs scaffold | ✅ Done |
| `BrandColors.swift` — 5 roles, light + dark | ✅ Done |
| Data models + mock data | ✅ Done |
| ViewModels — `LocationViewModel`, `RouteViewModel` | ✅ Done |
| View stubs — all 9 screens | ✅ Done |
| Xcode project wired, compiles clean | ✅ Done |
| ViewModel test coverage — 10 tests, all green | ✅ Done |
| Step 2: Navigation shell — `AppRoute` enum, `NavigationStack`, ViewModels injected at root | ✅ Done |
| Step 3: `PermissionsView` — full-screen, Atlas Obscura tone, reactive on `CLAuthorizationStatus` | ✅ Done |
| Design rule: no raw booleans — `RouteGenerationState` enum, `MoodCard.selectedMood` | ✅ Done |
| `Logger+Categories.swift` — 4 categories; `LocationViewModel` decorated with permission lifecycle logs | ✅ Done |
| Build fix: `NSLocationWhenInUseUsageDescription` added to build settings | ✅ Done |
| Step 4: `StartLocationView` — full-screen Map, draggable pin, reverse geocode, bottom Continue card | ✅ Done |
| Step 4: `StartLocationViewModel` — TDD cycles 11–15, `Geocoding` protocol + `MapKitGeocoder` | ✅ Done |
| Build fix: `UILaunchScreen` added to generated Info.plist (leftover from macOS target) | ✅ Done |
| Step 5: `RoutePreferencesView` — distance label, slider, mood section, Generate Routes CTA | ✅ Done |
| Step 5: `MoodCard` — selected/unselected states, primary/surface colors, tagline | ✅ Done |
| Step 5: `RoutePreferences.distanceLabel` — TDD cycles 16–18, pace formula 5.625 min/km | ✅ Done |
| iOS 26 deprecation fixes — `CLGeocoder` → `MapKitGeocoder`, `UIScreen.main` → `GeometryReader`, `placemark.name` → `mapItem.name` | ✅ Done |
| Step 6: `RouteGenerationView` — full-screen Map, sonar pulsing indicator, auto-advances on `.ready` | ✅ Done |
| Step 7: `RouteResultsView` — editorial header, `LazyVStack` of cards, back navigation | ✅ Done |
| Step 7: `RouteCandidateCard` — name, distance label, summary, tag pills, non-interactive map thumbnail with route polyline | ✅ Done |
| `RouteCandidate.distanceLabel` — moved from card to model, same pattern as `RoutePreferences` | ✅ Done |
| Step 8: `RouteDetailView` — GeometryReader 55/45 split, Map, gradient stats overlay, WhatYoullPass scroll, Start Run CTA | ✅ Done |
| Step 8: `PointOfInterestCard` — horizontal layout, 60×60 placeholder thumbnail, name + 2-line description | ✅ Done |
| Mock waypoints — 3 distinct Manhattan loops (Quiet Loop / Green Circuit / River Run) | ✅ Done |
| Route polyline on `RouteDetailView` — auto-fit camera to waypoint bounds | ✅ Done |
| Route polyline on `RouteCandidateCard` thumbnails | ✅ Done |
| POI annotations — `Annotation` with `star.circle.fill` in `BrandColors.accent` on `RouteDetailView` map | ✅ Done |
| Animated polyline draw-on — `routeProgress` state + `interpolatedRouteCoordinates` eases in over 1.5s | ✅ Done |
| Start Run → Apple Maps — `MKMapItem.forCurrentLocation()` + start coordinate, walking directions | ✅ Done |
| Step 9: End-to-end smoke test — full flow walkable, no crashes | ✅ Done |

---

## Key architectural decisions

- **ContentView gates on `locationViewModel.authorizationStatus == .notDetermined`** — no auxiliary boolean. When the system dialog is answered, `CLLocationManagerDelegate` fires, `authorizationStatus` updates via `@Observable`, ContentView re-renders automatically.
- **No raw `Bool` state** — state is either a dynamic service property or a purpose-built enum. See `STYLE_GUIDE.md`.
- **`LocationManaging` protocol** — test seam for `CLLocationManager`. Tests call delegate methods directly on `LocationViewModel` with a dummy manager; the VM reads from `self.manager` rather than the passed argument.
- **`Geocoding` protocol** — deep module: returns `String?` label directly. `MapKitGeocoder` uses `MKLocalSearch` with coordinate string query. `MockGeocoder` in tests is trivial. `CLGeocoder` was deprecated in iOS 26; this seam made the swap a one-file change.
- **`StartLocationViewModel` owns `onContinue`** — view creates VM via `@State` in `init`; `onContinue` closure stored in VM, not the view.
- **`distanceLabel` on model, not view** — both `RoutePreferences` and `RouteCandidate` expose `distanceLabel` as a pure computed property. TDD-tested on `RoutePreferences` (cycles 16–18).
- **`startLocation` threaded through navigation** — `RouteResultsView` and `RouteDetailView` both receive `startLocation: StartLocation` for map centering.
- **Non-interactive maps use `interactionModes: []`** — `RouteCandidateCard` thumbnails and `RouteDetailView` map use `Map(position: .constant(...), interactionModes: [])`.
- **`RouteDetailView` layout** — `GeometryReader` + `VStack` for 55/45 map/scroll split; `safeAreaInset(edge: .bottom)` pins Start Run button without blocking scroll content.
- **Animated polyline draw-on** — `routeProgress: Double` state animated via `withAnimation(.easeInOut(duration: 1.5))` on `.onAppear`. `interpolatedRouteCoordinates` sub-segment interpolates between waypoints so the animation is smooth within each segment, not just waypoint-to-waypoint.
- **POI annotations** — `Annotation` views inside `Map { }` content builder, one per `PointOfInterest`. Uses `star.circle.fill` in `BrandColors.accent` to distinguish from standard map pins.
- **Start Run handoff** — `MKMapItem.openMaps(with: [.forCurrentLocation(), destination], launchOptions: walking)`. Multi-waypoint handoff was attempted but Apple Maps renders each coordinate as an isolated "Unknown Location" pin rather than a connected route.
- **Never edit `project.pbxproj` by hand** — project uses `PBXFileSystemSynchronizedRootGroup`; new files are auto-included.

---

## Open items carried forward

All steps complete. No open items.
