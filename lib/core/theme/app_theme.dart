import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {

  static ThemeData lightTheme =
  ThemeData(

    useMaterial3: true,

    scaffoldBackgroundColor:
    AppColors.background,

    fontFamily: 'Poppins',

    colorScheme:
    ColorScheme.fromSeed(

      seedColor:
      AppColors.primary,
    ),

    appBarTheme: const AppBarTheme(

      elevation: 0,

      backgroundColor:
      Colors.transparent,
    ),

    inputDecorationTheme:
    InputDecorationTheme(

      filled: true,

      fillColor: Colors.white,

      border:
      OutlineInputBorder(

        borderRadius:
        BorderRadius.circular(14),

        borderSide:
        BorderSide.none,
      ),
    ),
  );
}