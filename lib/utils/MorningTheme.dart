import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'MorningColor.dart';

ThemeData getAppTheme(
    BuildContext context, {
      Brightness? brightness,
      required Color primaryColor,
      required Color accentColor,
      required Color textColor,
      required Color inputBorderColor,
      required Color backgroundColor,
      String? locale,
    }) {
  final inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(12.r),
    borderSide: BorderSide(width: 2, color: inputBorderColor),
  );

  final MaterialColor primaryMaterial = MaterialColor(
    primaryColor.value,
    {for (var i in [50, 100, 200, 300, 400, 500, 600, 700, 800, 900]) i: primaryColor},
  );

  final headStyle = GoogleFonts.bebasNeue(
    fontWeight: FontWeight.w400,
    color: textColor,
  );

  final bodyText2 = GoogleFonts.bebasNeue(
    color: textColor,
    letterSpacing: -0.2,
    fontSize: 14.sp,
    height: 1.42,
    fontWeight: FontWeight.w400,
  );

  var textTheme = TextTheme(
    titleMedium: GoogleFonts.bebasNeue(
      color: MorningColor.grayTextColor,
      fontWeight: FontWeight.normal,
      letterSpacing: -0.4,
      fontSize: 12.sp,
    ),
    titleSmall: GoogleFonts.bebasNeue(
      color: MorningColor.textBlack,
      letterSpacing: -0.6,
      fontSize: 14.sp,
      fontWeight: FontWeight.w400,
    ),
    bodyLarge: GoogleFonts.bebasNeue(
      height: 1.4,
      color: MorningColor.grayTextColor,
      fontSize: 12.sp,
    ),
    bodyMedium: GoogleFonts.bebasNeue(
      color: Colors.black,
      fontSize: 11.sp,
      fontWeight: FontWeight.bold,
    ),
    labelLarge: GoogleFonts.bebasNeue(
      fontWeight: FontWeight.normal,
      color: Colors.white,
      fontSize: 12.sp,
    ),
    displayLarge: GoogleFonts.bebasNeue(
      color: Colors.black,
      fontSize: 18.sp,
      fontWeight: FontWeight.bold,
    ),
    displayMedium: GoogleFonts.bebasNeue(
      color: Colors.black,
      fontSize: 20.sp,
      fontWeight: FontWeight.bold,
    ),
    displaySmall: GoogleFonts.bebasNeue(
      color: Colors.black,
      fontSize: 16.sp,
      fontWeight: FontWeight.w900,
    ),
    headlineMedium: headStyle.copyWith(
      fontSize: 16.sp,
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
    headlineSmall: headStyle.copyWith(
      fontSize: 11.sp,
      color: Colors.white,
      fontWeight: FontWeight.w300,
    ),
    titleLarge: GoogleFonts.bebasNeue(
      decoration: TextDecoration.underline,
      fontWeight: FontWeight.w700,
      color: MorningColor.black,
      fontSize: 11.sp,
    ),
    bodySmall: GoogleFonts.bebasNeue(
      color: MorningColor.grayTextColor,
      fontSize: 12,
      fontWeight: FontWeight.bold,
    ),
    labelSmall: GoogleFonts.bebasNeue(
      color: Colors.black,
      fontSize: 24.sp,
      fontWeight: FontWeight.bold,
    ),
  );

  return ThemeData(
    useMaterial3: false,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: Colors.blue,
      selectionColor: accentColor,
      selectionHandleColor: accentColor,
    ),
    checkboxTheme: const CheckboxThemeData(
      side: BorderSide(color: MorningColor.white), // Border color when checked
    ),
    primaryColor: primaryColor,
    visualDensity: VisualDensity.adaptivePlatformDensity,
    scaffoldBackgroundColor: backgroundColor,
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: GoogleFonts.bebasNeue(
        fontWeight: FontWeight.w600,
        fontSize: 15.sp,
        height: 0,
        color: MorningColor.hintTextColor,
      ),
      border: inputBorder,
      focusedBorder: inputBorder.copyWith(
        borderSide: BorderSide(color: inputBorderColor, width: 1),
      ),
      disabledBorder: inputBorder,
      enabledBorder: inputBorder,
      labelStyle: GoogleFonts.bebasNeue(
        fontWeight: FontWeight.normal,
        color: textColor,
        letterSpacing: -0.2,
        fontSize: 16.sp,
      ),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 1.5,
      actionsIconTheme: const IconThemeData(size: 18.35),
      toolbarTextStyle: textTheme.bodyMedium,
      titleTextStyle: textTheme.titleLarge,
    ),
    textTheme: textTheme,

    dividerTheme: const DividerThemeData(thickness: 1, space: 0),
    iconTheme: const IconThemeData(size: 18.35),
    bottomSheetTheme: const BottomSheetThemeData(backgroundColor: null),
    colorScheme: ColorScheme.fromSwatch(
      primarySwatch: primaryMaterial,
      accentColor: accentColor,
      brightness: brightness!,
      backgroundColor: backgroundColor,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(backgroundColor: Colors.white),
  );
}

// Light & Dark themes remain unchanged, only your main getAppTheme uses GoogleFonts.
ThemeData getLightAppTheme(BuildContext context) {
  return getAppTheme(
    context,
    brightness: Brightness.light,
    primaryColor: MorningColor.lightBlue,
    accentColor: MorningColor.lightGreen,
    textColor: MorningColor.textBlack,
    inputBorderColor: MorningColor.lightGray2,
    backgroundColor: Colors.white,
  );
}

ThemeData getDarkAppTheme(BuildContext context, Locale? locale) {
  return getAppTheme(
    context,
    brightness: Brightness.dark,
    primaryColor: MorningColor.lightBlue,
    accentColor: MorningColor.lightGreen,
    textColor: Colors.white,
    inputBorderColor: Colors.grey,
    backgroundColor: MorningColor.white,
  );
}

final outlineBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(100.r),
  borderSide: const BorderSide(color: Colors.grey),
);

final roundedBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(23.r),
  borderSide: const BorderSide(color: Colors.transparent),
);
