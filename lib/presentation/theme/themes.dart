import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.lightBlue,
  primarySwatch: Colors.lightBlue,
  textTheme: TextTheme(
    bodyMedium: _baseLightTextStyle,
    bodySmall: _baseLightTextStyle.copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w300
    ),
    bodyLarge: _baseLightTextStyle.copyWith(
      fontSize: 22
    )
  ),
  colorScheme: ColorScheme.light(
    surface: Colors.white,
    primary: Colors.lightBlue,
    secondary: Colors.blueAccent.shade700,
  ),
  buttonTheme: ButtonThemeData(

  )
);

final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.orange,
    primarySwatch: Colors.orange,
    textTheme: TextTheme(
        bodyMedium: _baseDarkTextStyle,
        bodySmall: _baseDarkTextStyle.copyWith(
            fontSize: 16,
            fontWeight: FontWeight.w300
        ),
        bodyLarge: _baseDarkTextStyle.copyWith(
            fontSize: 22
        )
    ),
    colorScheme: ColorScheme.dark(
        surface: Colors.black,
        primary: Colors.orange,
        secondary: Colors.orangeAccent.shade200
    )
);

const _baseLightTextStyle = TextStyle(
    color: Colors.black,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    fontFamily: 'Poppins'
);

const _baseDarkTextStyle = TextStyle(
    color: Colors.white,
    fontSize: 18,
    fontWeight: FontWeight.w400,
    fontFamily: 'Poppins'
);