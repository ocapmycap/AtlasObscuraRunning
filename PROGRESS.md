# Start From Here Progress Log

This file is intentionally compact. Recent changes are described in detail. Older work is summarised by milestone to avoid loading the full historical log into LLM context.

---

## 2026-05-17 — Project initialised

### What changed

- Created `PROJECT.md`, `PROGRESS.md`, `HANDOFF.md`, `STYLE_GUIDE.md`, and `docs/agents/` scaffold.
- Added product wireframes and Mermaid diagram in `references/`.
- Xcode project created with default SwiftUI template.

### Why it changed

New project — establishing Claude Code collaboration layer.

### What remains

- Begin feature work per `PLAN.md`.

---

## 2026-05-17 — Foundation built

### What changed

- Created `BrandColors.swift` with 5 color roles anchored to Atlas Obscura green (H: 0.454, RGB 0.106/0.365/0.294). Light + dark variants. Includes Canvas preview.
- Created all data models: `RouteMood`, `RoutePreferences`, `RouteCandidate`, `PointOfInterest`, `StartLocation`.
- Created `MockData/MockRoutes.swift` with 3 route candidates, 5 POIs, NYC start location.
- Created `ViewModels/LocationViewModel` (CLLocationManager + @Observable) and `RouteViewModel` (mock 2s generate delay).
- Created 9 view stubs across `Views/` — all compilable placeholders.
- Created `PLAN.md` — 9-step ordered build guide with done conditions, design constraints, and design system reference.
- Created `orient` skill at `~/.claude/skills/orient/` for session orientation.
- Added all files to Xcode target; project compiles clean.

### Why it changed

First build session — laying the full foundation before implementing any screens.

### What remains

- Steps 2–9 per `PLAN.md`: navigation shell → permissions → start location → preferences → generation → results → detail → smoke test.

---

## 2026-05-17 — ViewModel test coverage

### What changed

- Extracted `LocationManaging` protocol from `LocationViewModel`; `CLLocationManager` conforms via empty extension. ViewModel now accepts `any LocationManaging` injection (default: `CLLocationManager()`).
- Added `generateDelay: TimeInterval = 2.0` injection to `RouteViewModel` so async tests run in ~200ms instead of 2.5s.
- Wrote 10 Swift Testing tests across `RouteViewModelTests` and `LocationViewModelTests` (plus `MockLocationManager`). All tests in `AtlasObscuraRunningTests.swift`.
- Fixed test and UI test targets: both were defaulting to macOS; corrected to iOS (`TARGETED_DEVICE_FAMILY = 1`, `SUPPORTED_PLATFORMS = iphoneos iphonesimulator`).

### Why it changed

TDD session covering ViewModel behavior before building the navigation shell. `LocationManaging` protocol is the testability seam — `CLLocationManagerDelegate` methods take a concrete `CLLocationManager`, so tests call delegate methods directly on the ViewModel with a dummy manager; the ViewModel reads status from `self.manager` (the injected mock) rather than the passed argument.

### What remains

- Steps 3–9 per `PLAN.md`: permissions → start location → preferences → generation → results → detail → smoke test.

---

## 2026-05-17 — Navigation shell (Step 2)

### What changed

- Implemented `ContentView.swift`: `AppRoute` enum (4 cases), `NavigationStack` with typed path, `@State` ViewModels injected at root.
- Gate condition uses `@State var isLocationApproved` — PermissionsView is shown until the callback fires, not until `CLAuthorizationStatus` changes. This keeps ContentView decoupled from the permission lifecycle; Step 3 will call `onPermissionGranted` only after the system dialog is answered.
- `RouteGenerationView` stub updated with `isGenerating: Bool` and `onComplete: () -> Void`; auto-advances via `.onChange`.
- `PermissionsView` stub updated with a temporary "Allow Location" button so the full stub flow is walkable.

### Why it changed

Navigation shell is the prerequisite for all screen work. Initial gate used `@State var isLocationApproved: Bool` — subsequently removed in favour of observing `locationViewModel.authorizationStatus` directly (see Step 3 entry).

### What remains

- Steps 3–9 per `PLAN.md`: permissions → start location → preferences → generation → results → detail → smoke test.

---

## 2026-05-17 — PermissionsView + design rule + logging (Steps 3 + cross-cutting)

### What changed

- Implemented `PermissionsView`: full-screen `BrandColors.surface` background, `map.fill` icon, exploratory copy, full-width primary CTA. Interface is `onAllowTapped: () -> Void` only — ContentView gates reactively on `locationViewModel.authorizationStatus == .notDetermined`, no auxiliary boolean needed.
- Removed `@State var isLocationApproved` from `ContentView` — gate is now purely `authorizationStatus == .notDetermined`. When the system dialog is answered (any outcome), the delegate fires, `authorizationStatus` propagates via `@Observable`, and ContentView re-renders.
- Added `NSLocationWhenInUseUsageDescription` to build settings (`INFOPLIST_KEY_NSLocationWhenInUseUsageDescription`) — was missing, causing iOS to silently drop `requestWhenInUseAuthorization()` calls.
- **Design rule — no raw booleans:** `RouteViewModel.isGenerating: Bool` replaced by `RouteGenerationState` enum (`.idle / .generating / .ready`); `MoodCard.isSelected: Bool` replaced by `selectedMood: RouteMood` (card computes selection internally). Rule documented in `STYLE_GUIDE.md`.
- Created `Logging/Logger+Categories.swift` — 4 categories: `location`, `routing`, `navigation`, `viewCycle`.
- Decorated `LocationViewModel` with permission lifecycle log statements (init status, request called, authorization change with before/after). Used to diagnose the missing plist key.
- Updated `RouteGenerationView` to use `generationState: RouteGenerationState` instead of `isGenerating: Bool`.
- Updated all 10 tests to use `generationState` enum assertions.

### Why it changed

PermissionsView is the entry point. The plist key omission was diagnosed via OSLog — `requestPermission()` was being called (logged) but no authorization change followed (delegate never fired). The no-raw-booleans rule was established after noticing `isGenerating: Bool` and `isSelected: Bool` scattered across the codebase — enum state is more expressive and survives future state additions without breaking callers.

### What remains

- Steps 4–9 per `PLAN.md`: start location → preferences → generation → results → detail → smoke test.
