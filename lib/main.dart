import 'package:flutter/material.dart';
import 'package:jawara/home_page.dart';
import 'package:jawara/level_selector.dart';
import 'package:jawara/quiz_score.dart';
import 'package:jawara/signin.dart';
import 'package:jawara/splash.dart';
import 'package:jawara/onboarding.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:jawara/l10n/app_localizations.dart';
import 'package:jawara/selector.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF001BB7),
      onPrimary: Colors.white,
      secondary: Color(0xFF0046FF),
      onSecondary: Colors.white,
      error: Color(0xFFD64545),
      onError: Colors.white,
      surface: Color(0xfff9f8f2),
      onSurface: Color(0xFF2B2E34),
    );

    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        fontFamily: 'Open Souce One',
        textTheme: const TextTheme(
          titleMedium: TextStyle(
            fontSize: 42,
            fontVariations: [FontVariation.weight(750)],
          ),
          titleSmall: TextStyle(
            fontSize: 36,
            fontVariations: [FontVariation.weight(750)],
          ),
          bodyLarge: TextStyle(
            fontSize: 28,
            fontVariations: [FontVariation.weight(600)],
          ),
          bodyMedium: TextStyle(
            fontSize: 18,
            fontVariations: [FontVariation.weight(500)],
          ),
          bodySmall: TextStyle(
            fontSize: 16,
            fontVariations: [FontVariation.weight(500)],
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.symmetric(vertical: 22, horizontal: 24),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFCCCCCC), width: 1),
            borderRadius: BorderRadius.circular(100),
          ),

          border: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFCCCCCC), width: 1),
            borderRadius: BorderRadius.circular(100),
          ),

          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: colorScheme.primary, width: 1),
            borderRadius: BorderRadius.circular(100),
          ),
          labelStyle: TextStyle(fontSize: 16, color: Colors.grey),
          hintStyle: TextStyle(fontSize: 16, color: Colors.grey),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
            ),
            backgroundColor: WidgetStatePropertyAll(colorScheme.primary),
            foregroundColor: WidgetStatePropertyAll(colorScheme.onPrimary),
            padding: WidgetStatePropertyAll(
              EdgeInsets.symmetric(vertical: 22, horizontal: 22),
            ),
            textStyle: WidgetStatePropertyAll(
              TextStyle(
                fontSize: 18,
                fontFamily: 'Open Souce One',
                fontVariations: [FontVariation('wght', 500)],
              ),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(100),
                side: BorderSide(width: 1),
              ),
            ),
            backgroundColor: WidgetStatePropertyAll(Colors.transparent),
            foregroundColor: WidgetStatePropertyAll(colorScheme.onSurface),
            padding: WidgetStatePropertyAll(
              EdgeInsets.symmetric(vertical: 22, horizontal: 24),
            ),
            textStyle: WidgetStatePropertyAll(
              TextStyle(
                fontSize: 18,
                fontFamily: 'Open Souce One',
                fontVariations: [FontVariation('wght', 500)],
              ),
            ),
          ),
        ),
      ),
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      home: const SplashScreen(),
    );
  }
}
