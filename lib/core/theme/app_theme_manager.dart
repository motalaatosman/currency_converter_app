import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors_manager.dart';

class AppTheme {
  ThemeData get light {
    return ThemeData(
      useMaterial3: false,
      fontFamily: getFontFamily(),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        color: Colors.white,
        elevation: 0.0,
        shadowColor: Colors.transparent,
        iconTheme: IconThemeData(
          color: Colors.black,
        ),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        contentPadding: EdgeInsets.all(8),
        hintStyle: TextStyle(
          fontSize: 14,
          color: ColorsManager.gray,
        ),
        labelStyle: TextStyle(
          fontSize: 14,
          color: ColorsManager.gray,
        ),
        errorStyle: TextStyle(
          fontSize: 12,
          color: ColorsManager.errorColor,
          fontWeight: FontWeight.normal,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.gray, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.gray, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.gray, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.gray, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(10)),
        ),
        alignLabelWithHint: true,
      ),
      textTheme: TextTheme(
        titleLarge: getTextStyle(
          fontSize: 28,
          fontFamily: getFontFamily(),
          fontWeight: FontWeight.w700,
        ),
        titleMedium: getTextStyle(
          fontSize: 24,
          fontFamily: getFontFamily(),
        ),
        titleSmall: getTextStyle(
          fontSize: 22,
          fontFamily: getFontFamily(),
        ),
        bodyLarge: getTextStyle(
          fontSize: 20,
          fontFamily: getFontFamily(),
          fontWeight: FontWeight.w700,
        ),
        bodyMedium: getTextStyle(
          fontSize: 18,
          fontFamily: getFontFamily(),
          fontWeight: FontWeight.w700,
        ),
        bodySmall: getTextStyle(
          fontSize: 16,
          fontFamily: getFontFamily(),
        ),
        labelLarge: getTextStyle(
          fontSize: 14,
          fontFamily: getFontFamily(),
          fontWeight: FontWeight.normal,
        ), //Regular
      ),
      scaffoldBackgroundColor: Colors.white,
      primaryColor: ColorsManager.primaryColor,
      splashColor: Colors.transparent,
    );
  }

  String getFontFamily() => "Apercu";

  static TextStyle getTextStyle({
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.normal,
    String fontFamily = "Apercu",
    Color color = ColorsManager.textColor,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontWeight: fontWeight,
      fontSize: fontSize,
      color: color,
    );
  }
}
