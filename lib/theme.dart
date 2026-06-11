import 'package:flutter/cupertino.dart';

class LivTheme {
  static CupertinoThemeData getThemeData() {
    const primaryColor = Color(0xFFFF6B6B);
    const secondaryColor = CupertinoColors.white;

    return const CupertinoThemeData(
      brightness: Brightness.light,
      primaryColor: primaryColor,
      primaryContrastingColor: secondaryColor,
      textTheme: CupertinoTextThemeData(
        primaryColor: primaryColor,
      ),
      barBackgroundColor: secondaryColor,
      scaffoldBackgroundColor: secondaryColor,
    );
  }
}
