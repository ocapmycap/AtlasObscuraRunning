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

- Steps 2–9 per `PLAN.md`: navigation shell → permissions → start location → preferences → generation → results → detail → smoke test.
