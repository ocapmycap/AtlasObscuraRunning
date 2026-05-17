# PROJECT.md

> **Project:** Start From Here — iOS app for traveling runners to generate a loop from their current location and discover interesting places along the way.

---

# Identity

| Field         | Value                        |
| ------------- | ---------------------------- |
| Internal name | Start From Here              |
| Public name   | Start From Here              |
| Purpose       | Help traveling runners generate a running loop from their current location and discover curious places along the route |
| Primary user  | Business traveler staying in a hotel in an unfamiliar city who wants a trustworthy loop, no manual planning, and a sense of discovery |
| Current phase | Greenfield / prototype       |

---

# Tech Stack

| Layer    | Technology |
| -------- | ---------- |
| Language | Swift |
| Frontend | SwiftUI |
| Backend  | None (prototype) |
| Database | None (prototype) |
| Hosting  | iOS / TestFlight |

---

# Repo Structure

```
AtlasObscuraRunning/
├── AtlasObscuraRunning/         ← App source (Swift/SwiftUI)
│   ├── AtlasObscuraRunningApp.swift
│   └── ContentView.swift
├── AtlasObscuraRunningTests/    ← Unit tests
├── AtlasObscuraRunningUITests/  ← UI tests
├── AtlasObscuraRunning.xcodeproj/
└── references/                  ← Product docs, wireframes, diagrams
```

---

# Domain Model Overview

Key types used throughout the codebase. Use this vocabulary in issue titles, function names, and refactor proposals.

| Type | Description |
| ---- | ----------- |
| RunningLoop | A circular route that starts and ends at the same location |
| StartLocation | The user's current position (GPS) or a manually dragged pin |
| RouteMood | One of three route character types: Efficient, Green, or Waterfront |
| RouteCandidate | A single generated route option presented to the user |
| PointOfInterest | An Atlas Obscura–style notable place along a route (hidden café, old observatory, etc.) |
| RoutePreferences | User's chosen distance (3–15 km) and RouteMood |
| WhatYoullPass | The ordered list of PointsOfInterest on a selected RouteCandidate |

---

# Architecture Overview

<!-- TODO: Fill in as architecture emerges. Likely: SwiftUI view layer → ViewModel → route generation service → MapKit/external mapping API → Atlas Obscura API for PointsOfInterest -->

Prototype phase — no backend. Core user flow:

1. Request location permission
2. User sets RoutePreferences (distance + mood)
3. App generates 3 RouteCandidate options
4. User selects a RouteCandidate and sees WhatYoullPass

---

# Decisions Log

| Date | Decision | Why |
| ---- | -------- | --- |
| 2026-05-17 | Initial scaffold | Project setup |
| 2026-05-17 | Prototype with no backend | Greenfield phase — validate UX before adding infrastructure |
