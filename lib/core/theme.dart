import 'package:flutter/material.dart';

const appTextTheme = TextTheme(
  displayLarge: TextStyle(
    fontSize: 57,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.12,
  ),
  displayMedium: TextStyle(
    fontSize: 45,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.16,
  ),
  displaySmall: TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
    height: 1.22,
  ),
  headlineLarge: TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.25,
  ),
  headlineMedium: TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.29,
  ),
  headlineSmall: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.33,
  ),
  titleLarge: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    height: 1.27,
  ),
  titleMedium: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.15,
    height: 1.5,
  ),
  titleSmall: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  ),
  bodyLarge: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.5,
  ),
  bodyMedium: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.43,
  ),
  bodySmall: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.4,
    height: 1.33,
  ),
  labelLarge: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
    height: 1.43,
  ),
  labelMedium: TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.33,
  ),
  labelSmall: TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.23,
  ),
);

ThemeData appTheme() => ThemeData(
      fontFamily: 'Poppins',
      primaryTextTheme: appTextTheme.apply(
        bodyColor: Colors.black,
        displayColor: Colors.black,
      ),
      colorSchemeSeed: Colors.deepPurpleAccent,
      scaffoldBackgroundColor: Colors.white,
      inputDecorationTheme: const InputDecorationTheme().copyWith(
        border: const OutlineInputBorder(
          borderSide: BorderSide(
            width: 0.5,
            color: Colors.black,
          ),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: 0.5, color: Colors.black),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            width: 0.5,
            color: Colors.red,
          ),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            width: 0.5,
            color: Colors.red,
          ),
        ),
        prefixIconColor: Colors.deepPurpleAccent,
        suffixIconColor: Colors.deepPurpleAccent,
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.deepPurpleAccent,
            width: 0.5,
          ),
        ),
        labelStyle: appTextTheme.labelMedium,
        hintStyle: appTextTheme.labelMedium,
      ),
      canvasColor: Colors.white,
      textTheme: appTextTheme,
      appBarTheme: const AppBarTheme().copyWith(
        backgroundColor: Colors.deepPurpleAccent,
        titleTextStyle: appTextTheme.titleLarge,
        iconTheme: const IconThemeData().copyWith(color: Colors.white),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurpleAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          foregroundColor: Colors.white,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          foregroundColor: Colors.black,
          textStyle: const TextStyle(
            fontSize: 16,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData().copyWith(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        backgroundColor: Colors.white,
      ),
      snackBarTheme: const SnackBarThemeData().copyWith(
        backgroundColor: Colors.deepPurpleAccent,
        showCloseIcon: true,
        contentTextStyle: const TextStyle(
          color: Colors.white,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
            bottomLeft: Radius.zero,
            bottomRight: Radius.zero,
          ),
        ),
      ),
      cardTheme: const CardThemeData().copyWith(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        color: Colors.white,
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android:
              CupertinoPageTransitionsBuilder(), // or FadeUpwardsPageTransitionsBuilder()
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
        },
      ),
    );

ThemeData appDarkTheme() => ThemeData(
      brightness: Brightness.dark,
      fontFamily: 'Poppins',
      primaryTextTheme: appTextTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      colorSchemeSeed: Colors.deepPurpleAccent,
      scaffoldBackgroundColor: const Color(0xFF121212), // Dark background
      inputDecorationTheme: const InputDecorationTheme().copyWith(
        border: const OutlineInputBorder(
          borderSide: BorderSide(
            width: 0.5,
            color: Colors.white,
          ),
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(width: 0.5, color: Colors.white),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            width: 0.5,
            color: Colors.redAccent,
          ),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            width: 0.5,
            color: Colors.redAccent,
          ),
        ),
        prefixIconColor: Colors.deepPurpleAccent,
        suffixIconColor: Colors.deepPurpleAccent,
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.deepPurpleAccent,
            width: 0.5,
          ),
        ),
        labelStyle: appTextTheme.labelMedium?.copyWith(color: Colors.white70),
        hintStyle: appTextTheme.labelMedium?.copyWith(color: Colors.white54),
      ),
      canvasColor: const Color(0xFF121212),
      textTheme: appTextTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
      appBarTheme: const AppBarTheme().copyWith(
        backgroundColor: Colors.deepPurpleAccent,
        titleTextStyle: appTextTheme.titleLarge?.copyWith(color: Colors.white),
        iconTheme: const IconThemeData().copyWith(color: Colors.white),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurpleAccent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData().copyWith(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        backgroundColor: const Color(0xFF1E1E1E),
      ),
      snackBarTheme: const SnackBarThemeData().copyWith(
        backgroundColor: Colors.deepPurpleAccent,
        showCloseIcon: true,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
        ),
      ),
      cardTheme: const CardThemeData().copyWith(
        elevation: 2,
        color: const Color(0xFF1E1E1E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      dropdownMenuTheme: DropdownMenuThemeData().copyWith(
        inputDecorationTheme: InputDecorationTheme(
          isDense: true,
          alignLabelWithHint: true,
          labelStyle: appTextTheme.labelMedium,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.deepPurpleAccent),
            borderRadius: BorderRadius.all(Radius.circular(5)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.deepPurpleAccent),
            borderRadius: BorderRadius.all(Radius.circular(5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.deepPurpleAccent),
            borderRadius: BorderRadius.all(Radius.circular(5)),
          ),
        ),
      ),

      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
        },
      ),
    );

ThemeData dialogTheme() => ThemeData(
      inputDecorationTheme: const InputDecorationTheme().copyWith(
        hoverColor: Colors.black.withValues(),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color:
                Colors.black.withValues(alpha: (0.16 * 255).round().toDouble()),
            width: 1,
          ),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color:
                Colors.black.withValues(alpha: (0.16 * 255).round().toDouble()),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color:
                Colors.black.withValues(alpha: (0.16 * 255).round().toDouble()),
            width: 1,
          ),
        ),
      ),
    );
