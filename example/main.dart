// ignore_for_file: avoid_print

import 'package:uni_color_name/uni_color_name.dart';

void main() {
  final names = UniColorName<int>(zeplinPalette);

  print(names.value('forrest green')?.rgbInt8);
  print(names.name(RgbInt8Color.rgb(0x15, 0x44, 0x06)));
}
