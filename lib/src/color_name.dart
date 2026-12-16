part of '../uni_color_name.dart';

/// [T] is a type for [UniColor].
abstract class ColorName<T extends num, P extends UniPalette<T>> {
  const ColorName(this.palette);

  final P palette;

  ColorModel get model => palette.model;

  /// A value of color by [name].
  /// Use a [ColorNameStringExt.normalizedNameColor] for search.
  UniColor<T>? value(String name) =>
      palette[name] ?? palette[name.normalizedNameColor];

  /// A name of color by [color] with model (full color represenation).
  /// Match with respects to [decimals].
  String? name(UniColor<T> color, {int decimals = -1});

  /// A closest color from the [palette].
  /// See [ColorDistance].
  NumColor<T> closest(NumColor<T> color, ColorDistance cd);
}

/// A class for work with [UniPalette] and [UniColor] defined into [palette].
/// If [palette] is not defined use [UniPalette] with all known palettes.
class UniColorName<T extends num> extends ColorName<T, UniPalette<T>> {
  const UniColorName(super.palette);

  @override
  String? name(UniColor<T> color, {int decimals = -1}) =>
      _name(color, decimals: decimals);

  String? _name(UniColor<T> color, {int decimals = -1}) {
    for (final c in palette.list) {
      if (!color.sameModel(c)) {
        // TODO(sign): Convert between models.
        throw UnimplementedError(
          'Different models.'
          ' ${color.model} != ${c.model}',
        );
      }

      // match with precission
      if (color.equalChannels(c, decimals: decimals)) {
        return c.name;
      }
    }

    return null;
  }

  @override
  NumColor<T> closest(NumColor<T> color, ColorDistance cd) {
    // respect JavaScript limitation
    final maxIntValue = pow(2, 53).round() - 1;
    var min = maxIntValue.toDouble();
    late NumColor<T> found;
    for (final other in palette.list) {
      final d = cd.distance(color, other as NumColor<T>);
      if (d < min) {
        min = d;
        found = other;
      }
    }

    return found;
  }
}
