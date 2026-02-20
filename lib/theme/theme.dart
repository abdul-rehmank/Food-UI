import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors 
  // static const Color background = Colors.white;
  static const Color background = Color(0xff77C4C7);
  static const Color primary = Color(0xff44A9AA);
  static const Color button = Color(0xff0B2C2D);
  static const Color textLight = Color(0xffEAF6F6);

  // Text Styles
  static TextStyle headline = GoogleFonts.sofiaSans(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    color: Colors.black,
    height: 1.3,
  );

  static TextStyle buttonText = GoogleFonts.sofiaSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.black,
  );

  static TextStyle linkText = GoogleFonts.sofiaSans(
  fontSize: 15, 
  fontWeight: FontWeight.w600,
  color: Colors.black,
);


  static TextStyle actionText = GoogleFonts.sofiaSans(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: Colors.black,
);

  // App ThemeData
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: background,
    colorScheme: ColorScheme.fromSeed(seedColor: primary),
    textTheme: TextTheme(
      headlineMedium:  GoogleFonts.sofiaSans(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        color: Colors.white,
        height: 1.3,
      ),
      bodyMedium: GoogleFonts.sofiaSans(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff0B2C2D),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
        ),
        minimumSize: const Size(double.infinity, 52),
      ),
    ),
  );
}


  // // App ThemeData
  // static ThemeData lightTheme = ThemeData(
  //   scaffoldBackgroundColor: background,
  //   colorScheme: ColorScheme.fromSeed(seedColor: primary),
  //   textTheme: TextTheme(
  //     headlineMedium: headline,
  //     bodyMedium: linkText,
  //   ),
  //   elevatedButtonTheme: ElevatedButtonThemeData(
  //     style: ElevatedButton.styleFrom(
  //       backgroundColor: button,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(26),
  //       ),
  //       minimumSize: const Size(double.infinity, 52),
  //     ),
  //   ),
  // );
// }
