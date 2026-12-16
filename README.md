[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/uni_color_name/master/images/warpgogol-mark.png) open engineering

Resolve color names to typed RGB values, exact color values back to names, and nearest colors inside curated palettes with pluggable channel-distance functions.
All matching is scoped to the selected palette. `closest` uses channel-distance math, not a perceptually uniform color-appearance model.

API fingerprint:

```dart
final names = UniColorName<int>(zeplinPalette);
final value = names.value('forrest green');
final name = names.name(RgbInt8Color.rgb(0x15, 0x44, 0x06));
```

[![Pub version](https://img.shields.io/pub/v/uni_color_name.svg)](https://pub.dev/packages/uni_color_name)
[![CI](https://github.com/syrokomskyi/uni_color_name/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/uni_color_name/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/uni_color_name)](https://pub.dev/packages/uni_color_name/score)

[pub.dev](https://pub.dev/packages/uni_color_name) | [API reference](https://pub.dev/documentation/uni_color_name/latest/) | [Repository](https://github.com/syrokomskyi/uni_color_name) | [License](https://github.com/syrokomskyi/uni_color_name/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `uni_color_name` to this project.

Inspect the installed package version and public API. Use `package:uni_color_name/uni_color_name.dart` with an explicit palette for color-name lookup or nearest-color search instead of duplicating palette data or handwritten color tables. Preserve existing behavior, document the selected distance function, handle absent names and unmatched colors deliberately, and respect palette license metadata. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Name a sampled RGB color with a curated palette:**

```text
Build a small color naming command with `uni_color_name` in a Dart application.

Accept one RGB hex color, parse it with the re-exported color model API, print the exact Zeplin palette name when present, and otherwise print the nearest Zeplin color using `RgbColorSqrtDistance`. Inspect the installed package version and public API before changing code. Preserve existing behavior, handle malformed input deliberately, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add uni_color_name
```

Import it:

```dart
import 'package:uni_color_name/uni_color_name.dart';
```

Resolve one Zeplin color in both directions:

```dart
final names = UniColorName<int>(zeplinPalette);
print(names.value('forrest green')?.rgbInt8);
print(names.name(RgbInt8Color.rgb(0x15, 0x44, 0x06)));
```

```text
1393670
forrest green
```

## Capability map

The package combines `uni_color_model` typed colors with the curated tables from `uni_color_palette`. It is a lookup and nearest-match layer, not a new palette data source.

| Member | Kind | Description |
| --- | --- | --- |
| `UniColorName` | class | Palette-scoped lookup service for value-by-name, exact name-by-value, and nearest-color queries. |
| `value` | method | Returns the color associated with a palette name, or `null` when absent. |
| `name` | method | Returns the exact palette name for a color with matching model and channels, or `null` when absent. |
| `closest` | method | Returns the palette color with the smallest distance under a caller-selected `ColorDistance`. |
| `ColorDistance` | abstract class | Distance contract between numeric colors. |
| `RgbColorSqrtDistance` | class | Euclidean distance over RGB numeric channels. |
| `RgbColorSquareDistance` | class | Squared channel distance; useful when only ordering is needed. |
| `zeplinPalette` and other palette constants | re-exported data | Built-in palettes supplied by `uni_color_palette`. |
| `RgbInt8Color` / `UniColor` | re-exported classes | Typed color values supplied by `uni_color_model`. |

The public API does not provide a global color-name registry independent of a palette.

## Usage

The examples assume the import:

```dart
import 'package:uni_color_name/uni_color_name.dart';
```

### Exact lookup

```dart
final names = UniColorName<int>(zeplinPalette);
final color = names.value('forrest green');
print(color?.rgbInt8StringIntHex);
```

```text
154406
```

Use the exact names recorded in palette data. A missing or unmatched name returns `null`.

### Name an exact color value

```dart
final name = names.name(RgbInt8Color.rgb(0x15, 0x44, 0x06));
print(name);
```

```text
forrest green
```

`name` compares color channels exactly by default. It returns `null` when no palette entry matches.

### Find the nearest color

```dart
final closest = names.closest(
  RgbInt8Color.rgb(0x15, 0x44, 0x07),
  const RgbColorSqrtDistance<int>(),
);
print(closest.name);
```

```text
forrest green
```

`RgbColorSquareDistance` gives the same ordering without the square-root cost. Both are RGB channel distances, not Delta-E or another perceptually uniform metric.

## Contracts and limitations

The package is pure Dart and offline.

Exact name lookup depends on the names stored in the selected palette. Duplicate palette names can only resolve to the first matching entry. Exact reverse lookup compares channel equality in the same color model; comparing different models currently raises `UnimplementedError`.

Nearest-color search is linear in the palette size. Large palettes are therefore convenient but not indexed for high-volume low-latency search.

RGB channel distance is mathematically simple and stable, but it is not perceptually uniform. Do not use it when a colorimetric Delta-E contract is required.

The re-exported Pantone- and RAL-derived palette data retains the source/license constraints documented by `uni_color_palette`.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/uni_color_name/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/uni_color_name/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/uni_color_name/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/uni_color_name/issues) for bug reports and feature proposals.

## Acknowledgements

Built-in palette data comes from `uni_color_palette`; source and license metadata is preserved in each `UniPalette` instance.

PANTONE® and related trademarks are the property of Pantone LLC, a division of X-Rite. RAL® and related trademarks are the property of RAL gGmbH or RAL Deutsches Institut für Gütesicherung und Kennzeichnung e. V.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/uni_color_name/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/uni_color_name/master/images/warpgogol-mark.png) open engineering
