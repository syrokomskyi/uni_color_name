# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.1.1

### Changed

- Rebuilt the README and supporting documentation through `dart_flutter_fresher` according to the Warpgogol documentation standard, including exact-lookup and nearest-color examples, palette-scoping and distance-metric boundaries, provenance notes, and package-specific agent prompts.
- Corrected the pubspec description so it no longer overclaims fuzzy search behavior.
- Made the root example deterministic by printing the numeric RGB value and exact reverse name lookup.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.14.0 <4.0.0` for the current runtime dependency line.
- Updated fleet-internal dependency constraints to the new published line: `uni_color_model` `^1.1.0`, `uni_color_palette` `^1.1.0`.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Narrowed the `uni_color_model` and `uni_color_palette` constraints to the 1.x stabilization line for publication because their APIs are re-exported.
- Corrected repository and documentation links to the current GitHub namespace and `warpgogol.com` publisher.
- Corrected the fleet-internal dependency constraint form so package resolution reads it as a version constraint rather than a nested empty mapping.

## 0.7.0

### Changed

- Refactored after `uni_color_model` changes.
- Removed `tools`; that functionality already lives in `uni_color_palette`.

## 0.6.0

### Changed

- Split the original project into three packages: `uni_color_name`, `uni_color_model`, and `uni_color_palette`.

## 0.5.0

### Added

- Expanded `UniColor` with an alpha channel and updated palettes.
- Added a Flutter example with the Zeplin palette.
- Introduced `UniColorNoAlpha` and `UniColorShortNoAlpha`.
- Added `withAlpha` and `noAlpha` extensions.

### Changed

- Renamed `ColorModel.rgb` to `ColorModel.argb`, `withoutModel` to `noModel`, and `i256` to optimized `index256`.

### Docs

- Improved README welcome/TODO sections and platform support documentation.

## 0.4.1

### CI/Infra

- Fixed CI.

## 0.4.0

### Added

- Added `Palette.operator[](String colorName)`.
- Added a Flutter example visualizing the Zeplin palette.

### Changed

- Renamed some color conversion extensions.

### Docs

- Improved README.

### CI/Infra

- Added CI.

## 0.3.0

### Added

- Generalized `UniColor` and `Palette`.
- Added closest-color search with multiple color-distance formulas.
- Introduced converters to `UniPalette` work-in-progress.
- Introduced `UniPalette.list()`.
- Introduced `UniColor<int>.i256` for a one-dimensional index over the 0-255 channel range.

### Fixed

- Stabilized `UniPalette.file()`.

## 0.2.0

### Added

- Extended `ColorModel` and `Palette`.
- Introduced extensions for `UniColor` and `IntUniColor`.

## 0.1.0

### Added

- Initial release.
