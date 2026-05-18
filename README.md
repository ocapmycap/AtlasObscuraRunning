# Start From Here

**Start From Here** is an iOS prototype that generates a running loop from wherever a traveler is standing, and surfaces Atlas Obscura–style points of interest along the route. The target user is a business traveler with 45 minutes before their first meeting — someone who wants a trustworthy loop in an unfamiliar city without any planning. The premise is that Atlas Obscura's catalog is the ideal layer on top of a running route: it turns a workout into a small act of discovery. The prototype covers the full user flow — location permission, start pin, distance and mood preferences, route generation, a results carousel, and a detail view with an animated route and a *What You'll Pass* list — handing off to Apple Maps for navigation when the runner is ready to go.

The prototype was built entirely with Claude Code, Anthropic's AI coding assistant, in a single day. Rather than describing the feature list to the AI and hoping for the best, I structured the work around four lightweight documents — a domain model, a numbered build plan, a session handoff log, and a style guide — that the AI read at the start of every session to pick up exactly where the last one ended. This kept the codebase architecturally consistent across sessions and made each step reviewable before moving forward. The result is 9 screens, 18 passing unit tests, and a codebase with real seams: the route generation and points-of-interest layers are isolated behind protocols, so swapping mock data for live Atlas Obscura and routing APIs is a replacement, not a rewrite.

---

## What It Does

Start From Here solves a specific problem: you're a business traveler, you have 45 minutes before your first meeting, and you want a run — but you don't know the neighborhood. You don't want to plan; you want to go.

The app flow:

1. **Permissions** — requests location access in Atlas Obscura's editorial tone, not a generic system dialog explanation.
2. **Start Location** — edge-to-edge map with a draggable pin. Drag it to where you're actually starting (your hotel entrance, not your GPS blip indoors). Address reverse-geocodes in real time.
3. **Route Preferences** — choose your distance (3–15 km) and a mood: *Efficient* (direct loop), *Green* (parks and greenery), or *Waterfront* (rivers, harbors, coastline).
4. **Route Generation** — full-screen map with a sonar-pulse animation while routes are being found. Advances automatically when results are ready.
5. **Route Results** — three candidate routes, each with a miniature map thumbnail, distance, estimated time, and a short editorial description.
6. **Route Detail** — 55/45 map/content split. The route animates onto the map on arrival. Stats overlay the map. Below: the *What You'll Pass* list — Atlas Obscura–style points of interest ordered along your path. Tap *Start Run* to hand off to Apple Maps for turn-by-turn navigation.

---

## Technology

| Layer | Choice | Notes |
| ----- | ------ | ----- |
| Language | Swift 6 | Strict concurrency |
| UI | SwiftUI | No third-party UI libraries |
| Maps | MapKit (SwiftUI) | `Map`, `Annotation`, `MapPolyline` |
| Location | CoreLocation / `CLLocationManager` | Wrapped behind `LocationManaging` protocol for testability |
| Geocoding | `MKLocalSearch` | `CLGeocoder` was deprecated in iOS 26; seam made the swap a one-file change |
| Navigation | `NavigationStack` + `AppRoute` enum | Typed, push-based routing — no sheet spaghetti |
| State | `@Observable` ViewModels | No `ObservableObject`/`@Published`; modern macro-based observation |
| Testing | Swift Testing framework | 18 unit tests, all green |
| Backend | None | Prototype — all data is mocked |

### Design System

The visual tone is editorial and cartographic — closer to a premium travel magazine than a fitness dashboard. No neon, no gamification, no metric dashboards.

- **Primary:** Atlas Obscura forest green (H: 0.454, S: 0.710, B: 0.365)
- **Accent:** Warm amber (H: 0.085, S: 0.700, B: 0.880) — used for a single high-energy CTA per screen
- **Surface/onSurface:** Near-white card backgrounds, near-black body text
- Light mode only in prototype

Colors are defined in `BrandColors.swift` as a type-safe enum with light/dark variants, so no raw hex values appear anywhere in view code.

---

## How This Was Built

The prototype was built entirely with [Claude Code](https://claude.com/claude-code), Anthropic's AI coding assistant, in a single day of structured sessions. The key insight is that LLM-assisted development works best when the AI has reliable context — not just the code, but the *intent* behind it. A set of lightweight documentation artifacts made this possible.

### The Documentation System

Four files lived at the root of the repo and were read at the start of every session:

**`PROJECT.md`** — The single source of truth for what the app is, who it's for, the domain vocabulary, and architectural decisions. Whenever Claude and I agreed on a new convention (e.g., "never use raw booleans for state"), it went here. This prevented the AI from reverting to common-but-wrong patterns across sessions.

**`PLAN.md`** — A numbered build plan where each step has a clear done condition. The AI works through it in order. When a step is finished, it's marked complete. This gave every session a concrete starting point ("the first incomplete step") and prevented scope creep.

**`HANDOFF.md`** — Updated at the end of each session with what was completed, what's open, and any key architectural decisions made. Because LLM sessions have no persistent memory, this file *is* the memory. The next session reads it to pick up exactly where the last one left off.

**`STYLE_GUIDE.md`** — Captures visual and code conventions: tone keywords, color values, forbidden patterns (raw booleans, generic spinners, UIKit), commit format. Acts as a standing constraint the AI must honor without being reminded.

### The Development Loop

Each session followed the same pattern:

1. Run `/orient` — reads `HANDOFF.md` and `PLAN.md`, produces a one-paragraph briefing, confirms the next step.
2. Work through the step — the AI proposes code, I review it in Xcode, we iterate.
3. Run `/tdd` for any logic that needed test coverage — red → green → refactor in the terminal.
4. Update `HANDOFF.md` — capture what changed and any new decisions before closing the session.

This loop meant zero re-explanation overhead between sessions and a consistent architectural voice across the entire codebase.

---

## Running the Prototype

Requirements: Xcode 16+, iOS 26 simulator or device.

```bash
open AtlasObscuraRunning.xcodeproj
```

Build and run (`Cmd+R`). The app starts on the Permissions screen. Because the prototype uses mock data, route generation always returns the same three Manhattan loops. The full flow — from permissions to Start Run — is walkable end to end.

To run tests: `Cmd+U`.

---

## From Prototype to MVP: What Live APIs Would Unlock

The prototype demonstrates the UX concept. A working MVP needs three real integrations:

### 1. Atlas Obscura API — Points of Interest

The biggest differentiator. Right now `PointOfInterest` objects are hardcoded. A live integration would:

- Query the Atlas Obscura catalog by bounding box (the route's geographic envelope).
- Rank results by proximity to waypoints on the route.
- Pull real names, descriptions, and imagery into the *What You'll Pass* scroll.
- Surface hidden places the runner would never find on Google Maps — the kind of discovery that makes this feel like an Atlas Obscura product, not a generic fitness app.

### 2. Route Generation — Real Circular Loop Routing

Currently, waypoints are hand-authored Manhattan GeoJSON. A live system would:

- Accept a `StartLocation` + `RoutePreferences` (distance, mood).
- Return a circular route that actually starts and ends at the same coordinate, follows real streets, and matches the requested distance within tolerance.
- Mood filtering: *Green* routes would favor park paths; *Waterfront* routes would hug riverbanks. This could be achieved via OpenStreetMap tags, Strava's route API, or a custom routing layer on top of a graph database.

### 3. Turn-by-Turn Handoff — Multi-Waypoint Navigation

The current Start Run button hands off to Apple Maps with only the route start coordinate. Apple Maps then picks its own path. A real handoff would pass the full waypoint sequence, producing a guided run the user can actually follow without thinking.

Options:
- **Apple Maps multi-stop:** Supported in Maps URLs with encoded waypoints; has rendering quirks for pedestrian routes.
- **Komoot / Strava deep-link:** These apps handle running/walking routes well and accept coordinate arrays.
- **In-app navigation:** Build a simplified cue-based overlay using MapKit's `MKDirections` for each leg.

### What Stays the Same

The view layer, design system, and ViewModel architecture from this prototype carry forward directly. The seams are already in place: `Geocoding` is a protocol, route generation is isolated in `RouteViewModel.generateRoutes()`, and `PointOfInterest` is a plain struct ready to be populated from any JSON source. The MVP work is replacing mock implementations with real ones — not rebuilding the UI.

---

## File Map

```
AtlasObscuraRunning/
├── AtlasObscuraRunning/
│   ├── BrandColors.swift               Design system colors
│   ├── ContentView.swift               Root — gates on location auth
│   ├── Models/                         RouteCandidate, RouteMood, PointOfInterest, …
│   ├── MockData/MockRoutes.swift        3 Manhattan loops, 5 POIs
│   ├── ViewModels/
│   │   ├── LocationViewModel.swift      CLLocationManager + authorizationStatus
│   │   ├── RouteViewModel.swift         generateRoutes() — mock 2s delay
│   │   └── StartLocationViewModel.swift Geocoding + pin state
│   ├── Views/
│   │   ├── PermissionsView.swift
│   │   ├── StartLocationView.swift
│   │   ├── RoutePreferencesView.swift
│   │   ├── RouteGenerationView.swift
│   │   ├── RouteResultsView.swift
│   │   ├── RouteDetailView.swift
│   │   └── Components/                 MoodCard, RouteCandidateCard, PointOfInterestCard
│   └── Logging/Logger+Categories.swift OSLog categories
├── AtlasObscuraRunningTests/           18 unit tests
├── PROJECT.md                          Domain model, decisions log
├── PLAN.md                             Build plan (all steps complete)
├── HANDOFF.md                          Session state
└── STYLE_GUIDE.md                      Visual + code conventions
```
