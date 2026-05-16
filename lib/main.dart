import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/config_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const SquatCounterApp());
}

class SquatCounterApp extends StatelessWidget {
  const SquatCounterApp({super.key});

  static const _black = Color(0xFF0D0D0D);
  static const _carbon = Color(0xFF1A1A1A);
  static const _red = Color(0xFFE53935);
  static const _redDark = Color(0xFF7F0000);
  static const _onSurface = Color(0xFFEEEEEE);

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.dark(
      primary: _red,
      onPrimary: Colors.white,
      primaryContainer: _redDark,
      onPrimaryContainer: const Color(0xFFFFCDD2),
      secondary: const Color(0xFFBDBDBD),
      onSecondary: _black,
      surface: _black,
      onSurface: _onSurface,
      onSurfaceVariant: const Color(0xFF9E9E9E),
      outline: const Color(0xFF3A3A3A),
      outlineVariant: const Color(0xFF2A2A2A),
      error: const Color(0xFFEF9A9A),
      onError: _black,
    ).copyWith(
      surfaceContainer: const Color(0xFF141414),
      surfaceContainerLow: const Color(0xFF111111),
      surfaceContainerHigh: const Color(0xFF1E1E1E),
      surfaceContainerHighest: _carbon,
    );

    return MaterialApp(
      title: 'Squat Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: scheme,
        useMaterial3: true,
        scaffoldBackgroundColor: _black,
        appBarTheme: const AppBarTheme(
          backgroundColor: _black,
          foregroundColor: _onSurface,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: _red,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: _red,
            side: const BorderSide(color: Color(0xFF3A3A3A)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(foregroundColor: _onSurface),
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: _red,
          linearTrackColor: _carbon,
        ),
        dividerTheme: const DividerThemeData(color: Color(0xFF2A2A2A)),
      ),
      home: const ConfigScreen(),
    );
  }
}
