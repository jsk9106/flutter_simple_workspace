import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttter_simple_workspace/design/themes/f_colors.dart';
import 'package:fluttter_simple_workspace/extentions/context_extension.dart';

class FTheme {
  static String get defaultFontFamily => 'Pretendard';

  static TextTheme get lightTextTheme =>
      ThemeData.light().textTheme.apply(fontFamily: defaultFontFamily);

  static TextTheme get darkTextTheme =>
      ThemeData.dark().textTheme.apply(fontFamily: defaultFontFamily);

  static ThemeData light(context) => ThemeData.light().copyWith(
    textTheme: lightTextTheme,
    appBarTheme: const AppBarTheme(
      systemOverlayStyle:
          SystemUiOverlayStyle.dark, // Light Mode에서 상태 표시줄 아이콘을 어둡게
    ),
    scaffoldBackgroundColor: FColors.of(context).lightNormalN,
  );

  static ThemeData dark(context) => ThemeData.dark().copyWith(
    textTheme: darkTextTheme,
    appBarTheme: const AppBarTheme(
      systemOverlayStyle:
          SystemUiOverlayStyle.light, // Dark Mode에서 상태 표시줄 아이콘을 밝게
    ),
    scaffoldBackgroundColor: FColors.of(context).darkNormalN,
  );

  static bool isLightMode(BuildContext context) {
    return context.isBrightness;
  }
}
