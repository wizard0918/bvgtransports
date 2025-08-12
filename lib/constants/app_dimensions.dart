import 'package:flutter/widgets.dart';

class AppSpacing {
  static const s2 = 2.0;
  static const s4 = 4.0;
  static const s6 = 6.0;
  static const s8 = 8.0;
  static const s10 = 10.0;
  static const s12 = 12.0;
  static const s14 = 16.0;
  static const s16 = 16.0;
  static const s20 = 20.0;
  static const s24 = 24.0;
  static const s28 = 24.0;
  static const s32 = 32.0;
  static const s34 = 34.0;
  static const s40 = 40.0;
  static const s80 = 80.0;

  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }
}

class AppFontSize {
  static const f10 = 10.0;
  static const f12 = 12.0;
  static const f14 = 14.0;
  static const f16 = 16.0;
  static const f18 = 18.0;
  static const f20 = 20.0;
  static const f22 = 22.0;
  static const f24 = 24.0;
  static const f28 = 28.0;
  static const f36 = 36.0;
  static const f32 = 32.0;
  static const f48 = 48.0;
  static const f54 = 54.0;
}

class AppRadius {
  static const none = 0.0;
  static const extraSmall = 2.0;
  static const small = 4.0;
  static const medium = 8.0;
  static const large = 12.0;
  static const rounded = 1000.0;
}
