import 'package:bvg_transport/constants/color_constants.dart';
import 'package:bvg_transport/constants/font_constants.dart';
import 'package:bvg_transport/theme/text_styles.dart';
import 'package:flutter/material.dart';

class MyAppTheme {
  MyAppTheme._();

  static ThemeData appTheme = ThemeData(
    useMaterial3: true,
    fontFamily: FontConstants.inter,
    brightness: Brightness.light,
    scaffoldBackgroundColor: ColorConstants.scaffoldColor,
    primaryColor: ColorConstants.primaryColor,
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(color: ColorConstants.primaryColor),
      backgroundColor: ColorConstants.white,
      titleTextStyle: AppTextTheme.textTheme.titleLarge,
    ),
    textTheme: AppTextTheme.textTheme,
    primaryTextTheme: AppTextTheme.textTheme,
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(ColorConstants.white),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: ColorConstants.primaryColor,
      primary: ColorConstants.primaryColor,
      secondary: ColorConstants.blue600,
      error: ColorConstants.errorBg,
      onPrimary: ColorConstants.white,
      onSecondary: ColorConstants.white,
      onError: ColorConstants.white,
    ),
  );
}
