# Windows Development Environment — Initial Checklist

This document is a planning checklist. It does not mean the tools have already been installed or that a Chromium build has succeeded.

## Before fetching Chromium

1. Use a supported 64-bit Windows 10/11 development machine.
2. Check available disk space; Chromium source plus build outputs require substantial storage. Plan for hundreds of gigabytes of free space to avoid running out mid-build.
3. Check RAM and CPU capacity. A full Chromium build is resource-intensive.
4. Install the Visual Studio version and C++ workload required by the selected Chromium revision. Confirm the Windows SDK version from Chromium's current build instructions.
5. Install Git and configure line endings sensibly for a mixed-platform repository.
6. Obtain Google's official `depot_tools` and follow the official Chromium Windows build instructions.
7. Keep the Chromium checkout outside this repository, for example in a dedicated `chromium\src` working directory.
8. Fetch a specific Chromium revision and record it in project documentation.
9. Build unmodified Chromium first. Do not start Inveni UI changes until the baseline build is reproducible.

## Build workflow

The exact commands must follow the selected Chromium revision's official instructions. Broadly, the workflow is:

1. Configure depot_tools and the Windows build toolchain.
2. Fetch Chromium source.
3. Synchronize dependencies.
4. Generate build files with GN.
5. Compile with Ninja.
6. Launch the resulting browser and verify basic navigation.
7. Record the revision, tool versions, build arguments, and known issues.

Do not copy random GN arguments from another Chromium version; build arguments and toolchain requirements change.

## First engineering proof

- A clean upstream Chromium checkout builds successfully.
- The resulting executable launches.
- HTTPS pages load with valid certificates.
- Browser closes cleanly.
- The exact revision and build instructions are recorded.
