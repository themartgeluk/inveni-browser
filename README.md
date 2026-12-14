# Inveni Browser

**Browse Beyond.**

Inveni is a Windows-first, Chromium-based desktop browser focused on performance, privacy, and deep user customization.

> Project status: Phase 0 in progress. Windows build requirements are documented and a read-only host diagnostic is available. No Chromium build has been run yet.

## Project direction

- Chromium is the browser engine; Inveni owns its product UI, configuration, integrations, and release process.
- Windows 10/11 is the first target. macOS is a later platform goal.
- The visual identity uses a restrained translucent light-blue accent (`#90D5FF`).
- The browser interface should be customizable through an Interface Studio.
- The New Tab experience should be a programmable grid canvas with built-in and user-created widgets.
- Chrome-compatible extensions and full New Tab overrides are planned, alongside Inveni-specific APIs.
- Security, accessibility, stability, and measurable performance are release requirements.

## Repository layout

This repository contains Inveni-owned source, configuration, documentation, and tooling. Chromium's very large upstream source tree is managed separately using Chromium's supported checkout/build workflow; it is not vendored into this repository.

Planned top-level areas:

- `app/` — browser product integration and application-level behavior
- `ui/` — Inveni browser chrome and visual components
- `customization/` — customization engine, Interface Studio, Canvas, widgets, layouts
- `extensions/` — extension integration, APIs, permissions, management
- `store/` — future catalog and publishing services
- `security/` — security policy and integration
- `performance/` — benchmarks and performance budgets
- `sync/` — optional account and synchronization features
- `platform/` — Windows and future macOS integration
- `installer/` — packaging, installation, and updates
- `tests/` — automated and manual test suites
- `docs/` — architecture, roadmap, decisions, and contributor guidance
- `tools/` — developer scripts and build helpers

Directories will be added when their first real implementation lands; this list describes the intended architecture, not completed features.

## Development roadmap

See [docs/ROADMAP.md](docs/ROADMAP.md) for the version 0.1–1.0 plan and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for architectural principles.

## Development principles

1. No fake functionality: visible controls must perform their stated action.
2. Keep Chromium security boundaries and upstream security updates intact.
3. Measure performance rather than relying on impressions.
4. Keep custom widget and extension code isolated and permission-gated.
5. Test changes and keep builds reproducible.
6. Prefer small, reviewable changes over giant unverified rewrites.
7. Document important architectural decisions.
8. Do not claim a feature is complete until it is implemented and tested.

## Current status

The repository is at its initial foundation stage. The next engineering task is to document and verify the Windows Chromium development environment, pin a compatible Chromium revision, and establish a reproducible build workflow before implementing browser features.
