# Domain Docs

How engineering skills should consume this repo's domain documentation.

## Before exploring, read these

- **`PLAN.md`** at the repo root — ordered build steps with done conditions, design constraints per screen, and design system usage. Read this first for any feature work.
- **`PROJECT.md`** at the repo root — primary domain context: domain model, tech stack, repo structure, architecture, key decisions.
- **`HANDOFF.md`** at the repo root — current-session state: what's broken, what's in progress, the immediate next step.
- **`PROGRESS.md`** at the repo root — longitudinal log. Read for historical context.

## File structure

```
/
├── PROJECT.md       ← domain context (domain model, architecture, decisions)
├── PROGRESS.md      ← longitudinal log
├── HANDOFF.md       ← current session state
├── STYLE_GUIDE.md   ← visual and code style conventions
├── references/      ← product wireframes and diagrams
└── docs/
    ├── agents/      ← instructions for Claude Code skills
    └── adr/         ← Architecture Decision Records
```

## Use PROJECT.md's vocabulary

When naming domain concepts in issue titles, refactor proposals, or test names, use the terms defined in `PROJECT.md`'s **Domain Model Overview** section — e.g. `RouteCandidate`, `RouteMood`, `PointOfInterest`, `WhatYoullPass`.

## Flag Decisions Log conflicts

If your output contradicts an existing entry in `PROJECT.md`'s **Decisions Log** table, surface it explicitly rather than silently overriding it.
