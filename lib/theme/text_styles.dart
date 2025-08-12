import 'package:bvg_transport/constants/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:bvg_transport/constants/font_constants.dart';
import 'package:bvg_transport/constants/color_constants.dart';

class AppTextTheme {
  static TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f48,
      height: 56 / 48,
      color: ColorConstants.black,
    ),
    displayMedium: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f36,
      height: 42 / 36,
      color: ColorConstants.black,
    ),
    displaySmall: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f32,
      height: 38 / 32,
      color: ColorConstants.black,
    ),
    headlineLarge: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f28,
      height: 32 / 28,
      color: ColorConstants.black,
    ),
    headlineMedium: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f24,
      height: 28 / 24,
      color: ColorConstants.black,
    ),
    headlineSmall: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f20,
      height: 24 / 20,
      color: ColorConstants.black,
    ),
    titleLarge: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w500,
      fontSize: AppFontSize.f24,
      height: 28 / 24,
      color: ColorConstants.black,
    ),
    titleMedium: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w500,
      fontSize: AppFontSize.f18,
      height: 24 / 18,
      color: ColorConstants.black,
    ),
    titleSmall: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f16,
      height: 24 / 16,
      color: ColorConstants.black,
    ),
    labelLarge: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f14,
      height: 20 / 14,
      color: ColorConstants.black,
    ),
    labelMedium: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f12,
      height: 16 / 12,
      color: ColorConstants.black,
    ),
    labelSmall: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w600,
      fontSize: AppFontSize.f12,
      height: 16 / 12,
      color: ColorConstants.black,
    ),
    bodyLarge: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w400,
      fontSize: AppFontSize.f18,
      height: 24 / 18,
      color: ColorConstants.black,
    ),
    bodyMedium: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w400,
      fontSize: AppFontSize.f14,
      height: 20 / 14,
      color: ColorConstants.black,
    ),
    bodySmall: TextStyle(
      fontFamily: FontConstants.inter,
      fontWeight: FontWeight.w400,
      fontSize: AppFontSize.f12,
      height: 16 / 12,
      color: ColorConstants.black,
    ),
  );
}
