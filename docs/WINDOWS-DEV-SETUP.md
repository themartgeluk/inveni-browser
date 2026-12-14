# Windows Chromium Development Environment

**Status:** preparation guide; no local machine has been inspected and no Chromium build has been run yet.

This guide follows the current official Chromium Windows build documentation. Requirements change over time, so re-check the upstream guide before installing or upgrading tools:
https://chromium.googlesource.com/chromium/src/+/main/docs/windows_build_instructions.md

## Current upstream baseline

The current upstream guide lists Windows 10 or newer on x86-64, at least 8 GB RAM (more than 16 GB highly recommended), at least 100 GB free on an NTFS drive, Visual Studio 2026 (18.0+) with Desktop development with C++ and MFC/ATL support, Windows 11 SDK 10.0.28000.2270, and on Windows 11 SDK Debugging Tools 10.0.26100.3323 or newer.

These requirements can change. Match the toolchain to the exact Chromium revision we select.

## Host strategy

- First target: Windows x64.
- Keep Chromium outside this Git repository, e.g. `C:\src\chromium\src`.
- Keep depot_tools separately, e.g. `C:\src\depot_tools`.
- Do not pin a Chromium commit until the build host and its toolchain are checked. The chosen revision needs a reproducible build and a practical security-update path.

## Inspect the machine first

Run this read-only diagnostic from the repository root in PowerShell:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\tools\check-windows-build-prereqs.ps1
```

It reports Windows version, architecture, RAM, free disk space, NTFS status, and Visual Studio detection. It does not install software or change system settings. If the machine is below upstream requirements, stop before downloading Chromium.

## Install the toolchain after the host check

1. Install Visual Studio 2026 Community, subject to its license terms.
2. Select **Desktop development with C++** and **MFC/ATL support**.
3. Ensure the Windows SDK and SDK Debugging Tools listed above are installed.
4. Install Git for Windows.
5. In `C:\src`, clone official depot_tools:

```bat
cd /d C:\src
git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git
```

6. Put `C:\src\depot_tools` at the front of the user PATH, ahead of other Git/Python installations.
7. Set the user environment variable `DEPOT_TOOLS_WIN_TOOLCHAIN` to `0`.
8. Open a fresh **Command Prompt (cmd.exe)** and run `gclient` once to bootstrap depot_tools.

## Fetch and build an upstream baseline

Only do this after checking the selected revision's official toolchain requirements. Typical workflow:

```bat
cd /d C:\src
mkdir chromium
cd chromium
fetch chromium
cd src
gn gen out\Default
autoninja -C out\Default chrome
```

A full build can take a long time and consume substantial disk space. Exact commands/build arguments must be checked against the pinned revision.

## Acceptance checklist

- [ ] Machine meets selected revision requirements.
- [ ] Required Visual Studio C++ components and Windows SDK are installed.
- [ ] depot_tools is first in PATH.
- [ ] `DEPOT_TOOLS_WIN_TOOLCHAIN=0` is set.
- [ ] `gclient` completes in cmd.exe.
- [ ] Chromium sync and GN generation complete.
- [ ] `autoninja` builds the Chrome target.
- [ ] Browser launches and opens an HTTPS page.
- [ ] Revision, tool versions, build args, and test result are recorded.

## Official references

- [Chromium Windows build instructions](https://chromium.googlesource.com/chromium/src/+/main/docs/windows_build_instructions.md)
- [Chromium depot_tools](https://chromium.googlesource.com/chromium/tools/depot_tools/)

Avoid stale tutorials: Visual Studio and Windows SDK requirements change with upstream.
