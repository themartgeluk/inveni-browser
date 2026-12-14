# Inveni Browser — Architecture Notes

## 1. Product architecture

Inveni is a Chromium-based desktop browser, not an Electron application and not a website wrapped in a desktop shell. Chromium provides the browser engine, networking, rendering, process model, sandboxing, and much of the browser platform. Inveni owns its product identity, UI decisions, configuration, customization features, and distribution.

## 2. Source management

Keep two concerns distinct:

1. **Inveni repository** — this GitHub repository: product code, patches/integration code, documentation, tests, build orchestration, branding, and release tooling.
2. **Chromium upstream checkout** — a separate working tree fetched and managed with Google's official depot_tools workflow.

Do not commit the entire Chromium source tree into this repository. Record the exact upstream revision and the Inveni patch/integration strategy so builds can be reproduced. Evaluate whether changes should live as a small patch series, tracked integration files, or a maintained fork only after the first baseline build.

## 3. Main technical direction

- Language: primarily C++ for native browser integration and Chromium-facing code.
- Build: Chromium GN/Ninja toolchain and depot_tools workflow.
- Initial platform: Windows 10/11, subject to the selected Chromium revision's supported toolchain.
- UI: investigate Chromium Views/Aura and existing browser UI infrastructure before choosing implementation details. Prefer native Chromium-supported UI integration over a separate web-based shell.
- Automation: GitHub Actions for lightweight checks and documentation validation; full Chromium builds may require dedicated Windows build capacity and should not be assumed practical on standard hosted runners.

These are direction choices, not proof that the toolchain has been installed or that a build currently works.

## 4. Logical Inveni modules

The intended modules are:

- `app/`: product startup, browser integration, lifecycle.
- `ui/`: window frame, tabs, toolbars, menus, themes, accessibility.
- `customization/`: layout model, Interface Studio, Canvas, widgets, packages.
- `extensions/`: extension management integration, permissions, Inveni APIs.
- `store/`: future catalog services and moderation workflows.
- `security/`: threat models, permission policy, security integrations.
- `performance/`: benchmarks, budgets, profiling notes.
- `sync/`: optional synchronization and account features.
- `platform/windows/`: Windows-specific integration.
- `platform/macos/`: future macOS integration.
- `installer/`: packaging, signing, updates, rollback.
- `tests/`: unit, integration, browser, security, and UI tests.
- `docs/`: architecture decisions, build guides, roadmap.

Create directories when implementation begins rather than adding empty placeholder trees prematurely.

## 5. Customization security model

Custom widgets and extensions are untrusted code.

- Never execute user-authored widget code inside the privileged browser UI process.
- Use isolated renderer/extension contexts and Chromium's security model.
- Define a narrow, versioned Widget API.
- Require explicit permissions for sensitive capabilities.
- Validate imported layout/widget packages and treat metadata as untrusted.
- Provide disable/reset/recovery paths if a widget breaks the New Tab page.
- Apply resource limits and prevent arbitrary access to browser profile secrets.
- Document that extensions can access only capabilities granted through their permission model.

## 6. Extension compatibility

Use Chromium's extension infrastructure where practical. Compatibility must be tested against real extensions and documented by API. Chrome Web Store availability, policies, and every Chrome-specific API must not be assumed. New Tab replacement support should use the supported extension override mechanism when available in the chosen Chromium build.

## 7. Privacy and security principles

- Preserve Chromium sandboxing, site isolation, TLS/certificate validation, and secure update mechanisms.
- Keep Chromium security updates on a defined cadence.
- Store credentials using established Chromium/platform facilities; do not invent cryptography.
- Make sync opt-in and transparent.
- Minimize telemetry; any diagnostics must be disclosed and controllable.
- Review dependencies, licenses, and third-party assets.

## 8. Performance principles

- Benchmark against the same Chromium revision and test conditions.
- Measure startup, navigation, memory, CPU/GPU, and UI responsiveness.
- Avoid loading all New Tab widgets before they are visible.
- Keep expensive customization work off critical navigation paths.
- Do not trade security or correctness for benchmark gains.

## 9. Decision records

Significant choices should be recorded in `docs/decisions/` with context, options, decision, and consequences. Early decisions still to validate include:

- Exact Chromium revision and update cadence.
- Best integration point for Inveni's browser UI.
- How to carry Inveni patches across Chromium updates.
- Windows build host requirements and CI strategy.
- Widget sandbox and permission implementation details.
- Extension compatibility target and test suite.
