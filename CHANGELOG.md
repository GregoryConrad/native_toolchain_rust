# Change Log

All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## 2026-12-23

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.2.0`](#native_toolchain_rust---v120)

---

#### `native_toolchain_rust` - `v1.2.0`

 - **FEAT**: build with the cargo on PATH when rustup isn't installed ([#138](https://github.com/GregoryConrad/native_toolchain_rust/issues/138)).


## 2026-12-03

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.1.2`](#native_toolchain_rust---v112)

---

#### `native_toolchain_rust` - `v1.1.2`

 - **FIX**: Extended Windows path format to URI ([#134](https://github.com/GregoryConrad/native_toolchain_rust/issues/134)).


## 2026-11-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.1.1`](#native_toolchain_rust---v111)

---

#### `native_toolchain_rust` - `v1.1.1`

 - **FIX**: rebuild when the crate's manifest, lockfile, build script or toolchain changes ([#130](https://github.com/GregoryConrad/native_toolchain_rust/issues/130)).


## 2026-11-14

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.1.0`](#native_toolchain_rust---v110)

---

#### `native_toolchain_rust` - `v1.1.0`

 - **FIX**: support 16 KB page sizes on 64 bit Android targets ([#126](https://github.com/GregoryConrad/native_toolchain_rust/issues/126)).
 - **FIX**: respect a user-provided CARGO_TARGET_DIR ([#125](https://github.com/GregoryConrad/native_toolchain_rust/issues/125)).
 - **FIX**: require only the crate type for the requested link mode ([#124](https://github.com/GregoryConrad/native_toolchain_rust/issues/124)).
 - **FIX**: handle paths with escaped spaces in Cargo dep-info files ([#121](https://github.com/GregoryConrad/native_toolchain_rust/issues/121)).
 - **FEAT**: honor the Android API requested by Rust build hooks ([#122](https://github.com/GregoryConrad/native_toolchain_rust/issues/122)).


## 2026-09-10

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.7`](#native_toolchain_rust---v107)

---

#### `native_toolchain_rust` - `v1.0.7`

 - **FIX**: don't throw error when lib.name is null ([#104](https://github.com/GregoryConrad/native_toolchain_rust/issues/104)).


## 2026-08-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.6`](#native_toolchain_rust---v106)

---

#### `native_toolchain_rust` - `v1.0.6`

 - **FIX**: resolve rustup from HOME when not in PATH ([#99](https://github.com/GregoryConrad/native_toolchain_rust/issues/99)).


## 2026-08-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.5`](#native_toolchain_rust---v105)

---

#### `native_toolchain_rust` - `v1.0.5`

 - **FIX**: use lib.name instead of package.name if possible ([#98](https://github.com/GregoryConrad/native_toolchain_rust/issues/98)).


## 2026-06-07

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.4+0`](#native_toolchain_rust---v1040)

---

#### `native_toolchain_rust` - `v1.0.4+0`


## 2026-04-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.4`](#native_toolchain_rust---v104)

---

#### `native_toolchain_rust` - `v1.0.4`

 - **FIX**: do not include dep-info file itself as a tracked dependency ([#74](https://github.com/GregoryConrad/native_toolchain_rust/issues/74)).


## 2026-01-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.3`](#native_toolchain_rust---v103)

---

#### `native_toolchain_rust` - `v1.0.3`

 - **FIX**: use proper file extension for Android NDK ranlib on Windows ([#52](https://github.com/GregoryConrad/native_toolchain_rust/issues/52)).
 - **FIX**: fix `<target-triple>-ranlib` command not found ([#50](https://github.com/GregoryConrad/native_toolchain_rust/issues/50)).


## 2025-12-23

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.2`](#native_toolchain_rust---v102)

---

#### `native_toolchain_rust` - `v1.0.2`

 - **FIX**: pass in no extra flag for debug mode ([#47](https://github.com/GregoryConrad/native_toolchain_rust/issues/47)).


## 2025-12-06

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.1`](#native_toolchain_rust---v101)

---

#### `native_toolchain_rust` - `v1.0.1`

 - **FIX**: improve colon handling in dependency discovery for windows ([#45](https://github.com/GregoryConrad/native_toolchain_rust/issues/45)).
 - **FIX**: add all build dependencies to the output for rebuilds ([#44](https://github.com/GregoryConrad/native_toolchain_rust/issues/44)).


## 2025-11-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rust` - `v1.0.0`](#native_toolchain_rust---v100)

---

#### `native_toolchain_rust` - `v1.0.0`

 - Rebrand to native_toolchain_rust from native_toolchain_rs

 - **DOCS**: update outdated "native assets" terminology.


## 2025-11-12

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v1.0.0`](#native_toolchain_rs---v100)

---

#### `native_toolchain_rs` - `v1.0.0`

 - Bump "native_toolchain_rs" to `1.0.0`.


## 2025-11-11

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.2+4`](#native_toolchain_rs---v0124)

---

#### `native_toolchain_rs` - `v0.1.2+4`

 - Bump dependencies


## 2025-10-18

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.2+3`](#native_toolchain_rs---v0123)

---

#### `native_toolchain_rs` - `v0.1.2+3`

 - **FIX**: set more NDK env vars + update examples ([#27](https://github.com/GregoryConrad/native_toolchain_rs/issues/27)).


## 2025-10-05

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.2+2`](#native_toolchain_rs---v0122)

---

#### `native_toolchain_rs` - `v0.1.2+2`

 - **FIX**: use the .cmd NDK clangs on Windows ([#24](https://github.com/GregoryConrad/native_toolchain_rs/issues/24)).


## 2025-10-04

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.2+1`](#native_toolchain_rs---v0121)

---

#### `native_toolchain_rs` - `v0.1.2+1`

 - **FIX**: drop .exe from NDK binaries and fix NDK target triples ([#22](https://github.com/GregoryConrad/native_toolchain_rs/issues/22)).


## 2025-10-01

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.2`](#native_toolchain_rs---v012)

---

#### `native_toolchain_rs` - `v0.1.2`

 - **FEAT**: add a default logger ([#20](https://github.com/GregoryConrad/native_toolchain_rs/issues/20)).
 - **FEAT**: make RustBuilder implement Builder interface ([#19](https://github.com/GregoryConrad/native_toolchain_rs/issues/19)).


## 2025-09-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.1+3`](#native_toolchain_rs---v0113)

---

#### `native_toolchain_rs` - `v0.1.1+3`

 - **FIX**: revert to test 1.26.2 for stable flutter.


## 2025-09-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.1+2`](#native_toolchain_rs---v0112)

---

#### `native_toolchain_rs` - `v0.1.1+2`

 - **FIX**: revert to meta 1.16 for stable flutter.


## 2025-09-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.1+1`](#native_toolchain_rs---v0111)

---

#### `native_toolchain_rs` - `v0.1.1+1`

 - **REFACTOR**: switch to monorepo ([#15](https://github.com/GregoryConrad/native_toolchain_rs/issues/15)).
 - **FIX**: ensure toolchain is downloaded when logger is null.
 - **FIX**: use corrected library file name.
 - **DOCS**: move lingering example dir to actual package.


## 2025-09-27

### Changes

---

Packages with breaking changes:

 - There are no breaking changes in this release.

Packages with other changes:

 - [`native_toolchain_rs` - `v0.1.1`](#native_toolchain_rs---v011)

---

#### `native_toolchain_rs` - `v0.1.1`

 - **FIX**: throw RustValidationException on bad toolchain, add unit tests ([#11](https://github.com/GregoryConrad/native_toolchain_rs/issues/11)).
 - **FEAT**: improve exception help messages ([#12](https://github.com/GregoryConrad/native_toolchain_rs/issues/12)).
 - **FEAT**: add exceptions to the public API ([#8](https://github.com/GregoryConrad/native_toolchain_rs/issues/8)).
 - **DOCS**: add reference to (WIP) examples directory ([#14](https://github.com/GregoryConrad/native_toolchain_rs/issues/14)).
 - **DOCS**: update package description ([#13](https://github.com/GregoryConrad/native_toolchain_rs/issues/13)).
 - **DOCS**: improve/clarify README ([#10](https://github.com/GregoryConrad/native_toolchain_rs/issues/10)).


## 2025-09-23

### Changes

---

Packages with breaking changes:

 - [`native_toolchain_rs` - `v0.1.0`](#native_toolchain_rs---v010)

Packages with other changes:

 - There are no other changes in this release.

---

#### `native_toolchain_rs` - `v0.1.0`

 - **BREAKING** **FEAT**: add working implementation.
