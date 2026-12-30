
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFF1764C0),
    ),

    scaffoldBackgroundColor: Colors.white,

    fontFamily: 'OpenSans Regular',

    textTheme: TextTheme(
      headlineMedium: TextStyle(
        fontFamily: 'OpenSans Bold',
        fontSize: 26,
      ),

      titleLarge: TextStyle(
        fontFamily: 'OpenSans Bold',
        fontSize: 20,
      ),

      titleMedium: TextStyle(
        fontFamily: 'OpenSans SemiBold',
        fontSize: 16,
      ),

      titleSmall: TextStyle(
        fontFamily: 'OpenSans SemiBold',
        fontSize: 14,
      ),

      bodyMedium: TextStyle(
        fontFamily: 'OpenSans Regular',
        fontSize: 14,
      ),

      bodySmall: TextStyle(
        fontFamily: 'OpenSans Regular',
        fontSize: 12,
      ),
    ),
  );
}
