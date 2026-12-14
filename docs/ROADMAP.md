# Inveni Browser — Roadmap 0.1 to 1.0

This is the product roadmap. A milestone is complete only when its acceptance criteria are implemented, tested, and documented. Dates are intentionally not promised until the Chromium build environment and hardware constraints are known.

## Phase 0 — Project foundation

- Establish the GitHub repository, branch and review conventions.
- Record product requirements and architecture decisions.
- Select and pin a Chromium upstream revision after checking its support window.
- Verify Windows build prerequisites, disk space, RAM, and toolchain.
- Define reproducible developer setup and CI strategy.
- Keep Chromium's upstream checkout separate from Inveni-owned source.

**Exit criteria:** a documented, repeatable Windows developer environment and an agreed Chromium revision/build procedure.

## Phase 1 — Chromium integration / v0.1

- Fetch Chromium using the official depot_tools workflow.
- Build an unmodified baseline before applying Inveni changes.
- Add a minimal, traceable Inveni integration and product identity.
- Launch a Windows browser process and native window.
- Verify navigation, HTTP/HTTPS rendering, tabs at the engine level, and clean shutdown.
- Record build steps and known limitations.

**Exit criteria:** a locally reproducible Inveni-branded Windows build that opens and renders websites. This is an engineering proof-of-concept, not a polished browser release.

## Phase 2 — Inveni interface

- Implement a distinct Inveni window frame and browser UI.
- Horizontal tab strip at the top; address/navigation row below it.
- Navigation controls, omnibox, menus, context menus, window controls.
- Design system, typography, icons, spacing, motion, light/dark themes.
- Light-blue accent identity: #90D5FF, used with restraint and legible contrast.
- Keyboard navigation, focus states, high-DPI behavior, and accessibility.

**Exit criteria:** consistent, recognizable Inveni browser chrome that does not look like a Chrome reskin.

## Phase 3 — Browser essentials

- Tabs: create, close, duplicate, pin, group, reorder, restore.
- Bookmarks and folders; history; downloads.
- Search engine selection and omnibox suggestions.
- Profiles and guest/private browsing behavior.
- Password manager and autofill using secure platform/Chromium facilities.
- Import bookmarks/settings from other browsers.
- PDF viewing, printing, media controls, picture-in-picture, DevTools.
- Site permissions, dialogs, find-in-page, and error pages.

**Exit criteria:** dependable daily-browsing workflows with regression coverage.

## Phase 4 — Customization engine

### 4A. Interface Studio
- Enable/disable supported UI elements.
- Reorder and move toolbars, buttons, panels, and navigation elements.
- Configure tab bar, address bar, menus, sidebar, and shortcuts.
- Save, duplicate, reset, import, and export layouts.
- Share layouts through portable, versioned layout packages.

### 4B. Inveni Canvas (New Tab)
- Grid-based canvas with configurable rows, columns, spacing, and breakpoints.
- Drag, resize, reorder, snap, align, and configure widgets.
- Multiple pages/workspaces, backgrounds, themes, and presets.
- Persist layout state safely and recover from invalid layouts.

### 4C. Built-in widgets
- Clock, date/calendar, weather, search, bookmarks, shortcuts, notes, timer, RSS, media controls, and browser information.
- Widget settings, data refresh, loading/error states, and accessibility.

### 4D. Custom widgets and fully custom New Tab
- HTML/CSS/JavaScript authoring with editor, preview, logs, and versioned packages.
- A documented Inveni Widget API.
- Sandboxed execution, strict content/security boundaries, resource limits, and explicit permissions.
- Import/export and recovery tools.
- Extension-based New Tab replacement must work through supported Chromium extension mechanisms where compatible.

**Exit criteria:** users can meaningfully reshape the browser and create a personalized New Tab experience without compromising browser security.

## Phase 5 — Extension ecosystem and Inveni Store

- Reuse Chromium extension infrastructure wherever feasible.
- Test Chrome extension compatibility API-by-API; do not promise universal compatibility.
- Extension manager: install, enable, disable, remove, update, inspect permissions.
- Document Inveni-specific APIs and compatibility differences.
- Support extension-provided widgets and New Tab overrides.
- Store: categories, publisher profiles, versioning, release notes, update flow.
- Free submissions with review, automated scanning, reporting, and moderation.
- Clear permission disclosures and a way to revoke extension access.

**Exit criteria:** a safe, maintainable extension workflow and a functioning initial catalog. Store publishing remains subject to review and security checks.

## Phase 6 — Privacy and security

- Track Chromium security releases and define an upstream merge/update cadence.
- Preserve sandboxing, site isolation, certificate validation, and process boundaries.
- Site permission controls, cookie/storage controls, popup controls, and tracking protections.
- Privacy dashboard and understandable data-clearing controls.
- Private browsing isolation and clear explanations of what it does and does not protect.
- Secure storage for credentials and sensitive profile data.
- Threat model custom widgets, extensions, update delivery, and store submissions.
- Security review and dependency/license inventory before release.

**Exit criteria:** documented threat model, tested security boundaries, and a repeatable security-update process.

## Phase 7 — Performance and reliability

- Establish startup, navigation, memory, CPU, GPU, and responsiveness benchmarks.
- Define performance budgets on representative Windows hardware.
- Efficient widget rendering, lazy loading, background throttling, and tab discard/suspend behavior where safe.
- Profile and fix memory leaks, hangs, and unnecessary work.
- Crash diagnostics with privacy-respecting controls.
- Compare against a pinned Chromium baseline under repeatable conditions.

**Exit criteria:** published internal benchmark results, no known critical leaks/regressions, and performance budgets met.

## Phase 8 — Profiles and optional sync

- Local profiles, avatars, per-profile settings, and isolated browser data.
- Optional account-backed sync for bookmarks, history, extensions, layouts, and settings.
- Secure authentication and encrypted transport/storage design.
- Conflict handling, recovery, device management, and deletion/export controls.
- Sync must be opt-in and explain exactly what data is synchronized.

**Exit criteria:** reliable local profiles; sync is released only after its security and privacy design is reviewed.

## Phase 9 — First-run and product experience

- Welcome/setup flow and optional browser import.
- Default-browser setup guidance and file association handling.
- Customization onboarding and layout/widget presets.
- Keyboard shortcut editor; optional mouse gestures only if they remain predictable.
- Accessibility, localization, and clear update/recovery messaging.
- Polished offline, error, and crash-recovery experiences.
- Documentation and support/feedback channels.

**Exit criteria:** a new user can install, configure, and use Inveni without developer assistance.

## Phase 10 — Windows packaging and distribution

- Windows installer and uninstaller.
- Install location, Start menu and optional desktop shortcuts.
- Default-browser registration and supported file/protocol associations.
- Signed release artifacts and secure update channel.
- Update staging, rollback, profile/data migration, and failure recovery.
- GitHub release notes and stable/beta channel policy.

**Exit criteria:** repeatable install, upgrade, rollback, and uninstall tests on clean Windows systems.

## Phase 11 — macOS preparation

- Keep platform-specific code behind clear interfaces from the beginning.
- Audit Chromium/macOS requirements and supported build environment.
- Implement native window integration and platform conventions.
- Build, sign, notarize, package, and test on supported macOS hardware.
- Do not compromise Windows stability to rush cross-platform support.

**Exit criteria:** a separate macOS release candidate with its own QA and signing process.

## Phase 12 — v1.0 release

- Full regression suite across supported Windows versions.
- Website compatibility and extension compatibility testing.
- Security review, Chromium update verification, and dependency audit.
- Performance, memory, accessibility, installer, updater, and migration testing.
- Documentation, privacy disclosures, license notices, and release notes.
- Freeze scope, fix release blockers, publish stable 1.0.

**Exit criteria:** stable daily-use browser with a maintainable update path and no known release-blocking defects.

## Release discipline

- Keep a visible status for each milestone: planned, in progress, blocked, implemented, verified.
- Distinguish mockups and plans from working code.
- Every feature needs acceptance criteria and tests appropriate to its risk.
- Chromium updates and security fixes take priority over cosmetic roadmap work.
