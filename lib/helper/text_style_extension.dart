import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension TextSStyleExtension on TextStyle {
  /// title size 24 with normal weight
  TextStyle titleNormal() {
    return TextStyle(
      color: color,
      fontSize: 24.sp,
      fontWeight: FontWeight.normal,
      decoration: decoration,
      height: height,
      decorationColor: decorationColor,
    );
  }

  /// title size 16 with normal weight
  TextStyle titleRegularNormal() {
    return TextStyle(
      color: color,
      fontSize: 16.sp,
      fontWeight: FontWeight.normal,
      decoration: decoration,
      height: height,
      decorationColor: decorationColor,
    );
  }

  /// title size 16 with light weight
  TextStyle titleRegularLight() {
    return TextStyle(
      color: color,
      fontSize: 16.sp,
      fontWeight: FontWeight.w200,
      decoration: decoration,
      height: height,
      decorationColor: decorationColor,
    );
  }

  /// title size 24 with bold weight
  TextStyle titleBold() {
    return TextStyle(
      color: color,
      fontSize: 24.sp,
      fontWeight: FontWeight.bold,
      decoration: decoration,
      height: height,
      decorationColor: decorationColor,
    );
  }

  /// label size 16 with normal weight
  TextStyle labelNormal() {
    return TextStyle(
      color: color,
      fontSize: 16.sp,
      fontWeight: FontWeight.normal,
      decoration: decoration,
      height: height,
      decorationColor: decorationColor,
    );
  }

  /// value size 20 with bold weight
  TextStyle valueBold() {
    return TextStyle(
      color: color,
      fontSize: 20.sp,
      fontWeight: FontWeight.bold,
      decoration: decoration,
      height: height,
      decorationColor: decorationColor,
    );
  }

  /// tooltip size 14 with light weight
  TextStyle tooltipSmallLight() {
    return TextStyle(
      color: color,
      fontSize: 14.sp,
      fontWeight: FontWeight.w200,
      decoration: decoration,
      height: height,
      decorationColor: decorationColor,
    );
  }
}
