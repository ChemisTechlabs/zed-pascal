# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.3.0] - 2026-11-30

### Added

- Unleashed Pascal dialect support (`{$mode unleashed}`): `match`,
  `lock`/`trylock`, `async`/`await`, `defer`, `leave`, `for parallel`, tuples,
  `embed`/`union` records, string interpolation, digit separators
- `textobjects.scm`: select inside/around routines, anonymous methods,
  classes, records, interfaces and helpers; comment blocks
- `injections.scm`: SQL highlighting inside string literals (needs a SQL
  extension), conservative matching so prose strings are left alone
- `overrides.scm`: `string` and `comment` scopes, so the existing
  `not_in = ["string"]` auto-close rules in `config.toml` take effect
- `test/unleashed.pas`: Unleashed Pascal dialect fixture synced from
  tree-sitter-pascal (grammar-coverage only, not compiled by `just test`)

### Changed

- README dialects table now lists the `unleashed` feature flag
  (`{$mode unleashed}`: `match`, `lock`/`trylock`, `async`/`await`, `defer`,
  `leave`, `for parallel`, tuples, `embed`/`union` records, string
  interpolation, digit separators) and syncs the `fpc` row wording with
  tree-sitter-pascal

## [0.2.0] - 2026-11-18

### Added

- Language server support via [pasls](https://github.com/ChemisTechlabs/pascal-language-server),
  with prebuilt binaries downloaded automatically on first use (not available
  for macOS Intel or Windows ARM64)
- CI workflow running `cargo check --target wasm32-wasip2` on push/PR
- Per-platform defaults for `pasls` environment (`PP`, `FPCDIR`, `LAZARUSDIR`,
  `FPCTARGET`, `FPCTARGETCPU`) for macOS ARM/Intel, Linux, and Windows

### Changed

- Package edition updated to 2024

## [0.1.0] - 2026-02-05

### Changed

- Several syntax highlight improvements thanks to [@lystakata](https://github.com/lystakata)
  - Improvements for displaying generic types and indenting inline variables
  - Rewrite outline structure to better mimic Delphi structure pane
  - Restructure of indentation rules
  - Highlighting changes
  - Added `///` as document comments
  - Adjusted bracket queries for highlighting

## [0.0.1] - 2025-10-08

### Added

- Initial Pascal language extension for Zed Editor
- Grammar highlighting implementation
- Project structure and documentation
- README with feature status table
