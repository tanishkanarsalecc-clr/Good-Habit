import 'package:flutter/material.dart';

class AppTheme extends ChangeNotifier {

  ThemeMode mode =
      ThemeMode.dark;

  void toggle() {

    mode =
    mode ==
        ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;

    notifyListeners();
  }

  static ThemeData lightTheme = ThemeData(

    useMaterial3: true,

    brightness:
    Brightness.light,

    fontFamily:
    "Poppins",

    scaffoldBackgroundColor:
    const Color(
      0xffF7FAFD,
    ),

    colorScheme:

    ColorScheme.fromSeed(

      seedColor:
      const Color(
        0xff4B6BFB,
      ),

    ),

    cardTheme:

    CardThemeData(

      elevation: 0,

      shape:

      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(
          28,
        ),

      ),

    ),

    elevatedButtonTheme:

    ElevatedButtonThemeData(

      style:

      ElevatedButton.styleFrom(

        elevation: 0,

        minimumSize:
        const Size(
          double.infinity,
          58,
        ),

        shape:

        RoundedRectangleBorder(

          borderRadius:

          BorderRadius.circular(
            30,
          ),

        ),

      ),

    ),

  );

  static ThemeData darkTheme = ThemeData(

    useMaterial3: true,

    fontFamily:
    "Poppins",

    brightness:
    Brightness.dark,

    scaffoldBackgroundColor:
    const Color(
      0xff08111F,
    ),

    colorScheme:

    ColorScheme.fromSeed(

      brightness:
      Brightness.dark,

      seedColor:

      const Color(
        0xff5A6BFF,
      ),

    ),

    cardTheme:

    CardThemeData(

      elevation: 0,

      shape:

      RoundedRectangleBorder(

        borderRadius:
        BorderRadius.circular(
          28,
        ),

      ),

    ),

  );
}