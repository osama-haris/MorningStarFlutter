import 'package:flutter/material.dart';

class MorningColor {
  MorningColor._();

  static var transparentWhite = const Color(0x1AFFFFFF);

  static const Color themeColor = Color(0xFF365C5A);
  static const Color black = Color(0xFF000000);
  static const Color textBlack = Color(0xFF1B1B1B);
  static const Color bgTransparentBlack = Color(0x7F000000);
  static const Color purple700 = Color(0xFF3700B3);
  static const Color pinkColor = Color(0xFFFF2953);
  static const Color teal200 = Color(0xFF03DAC5);
  static const Color teal700 = Color(0xFF018786);

  static const Color cardviewBg = Color(0xFFF8F8F8);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightPurple = Color(0x1A9068E9);
  static const Color purple = Color(0xFF9068E9);
  static const Color yellow = Color(0xFFFFCA39);
  static const Color lightYellow = Color(0x1AFFCA39);
  static const Color orangeStatus = Color(0xFFFFCA39);
  static const Color red = Color(0xFFF83A3A);
  static const Color brightOrange = Color(0xFFFF9800);
  static const Color lightRed = Color(0x1AF83A3A);
  static const Color brightRed = Color(0xFFB70404);
  static const Color cardColor = Color(0xFFF1F5F9);
  static const Color shadesOfGrey = Color(0xFFB5B8B9);
  static const Color settingTextColor = Color(0xFFA2A2A2);
  static const Color background = Color(0xFFF9F9F9);
  static const Color transparentGray = Color(0x66A1A1A1);
  static const Color hintTextColor = Color(0xFFCECECE);
  static const Color splashBgColor = Color(0xFF0F172A);
  static const Color h1 = Color(0xffe60f172a);
  static const Color h3 = Color(0xfff20f172a);
  static const Color dividerColor = Color(0xFF707070);
  static const Color activateColor = Color(0xFF2959C9);
  static const Color lightBlue = Color(0xFF04BAEB);
  static const Color lightBlueBg = Color(0x1A04BAEB);
  static const Color sosBg = Color(0xFFEB043B);
  static const Color lightGreen = Color(0xFF0BC8BC);
  static const Color planBlueColor = Color(0xFF425CC2);
  static const Color planGreenColor = Color(0xFF6AC259);
  static const Color planGreenColorLight = Color(0xff99425cc2);
  static const Color lightGray1 = Color(0xff0000001f);
  static const Color lightTransparent = Color(0xff7900001f);
  static const Color planBlueColorLight = Color(0xff99425cc2);
  static const Color lightGray2 = Color(0xFFE2E8F0);
  static const Color lightGray3 = Color(0xFFF1F5F9);
  static const Color thumbColor = Color(0xFF04BAEB);
  static const Color grayTextColor = Color(0xFF6A6A6A);
  static const Color errorRedColor = Color(0xFFF83A3A);
  static const Color lightBlue600 = Color(0xffff039be5);
  static const Color lightBlue900 = Color(0xffff01579b);
  static const Color lightBlueA200 = Color(0xffff40c4ff);
  static const Color lightBlueA400 = Color(0xffff00b0ff);
  static const Color blackOverlay = Color(0x66000000);

  static const gradientBg = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [MorningColor.lightBlue, MorningColor.lightGreen],
  );
  static const shadowGradient = LinearGradient(
    colors: [
      Colors.black54,
      Colors.black45,
      Colors.black38,
      Colors.black26,
      Colors.black12,
      Colors.transparent,
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  static LinearGradient shadowWhiteGradient = LinearGradient(
    colors: [
      Colors.white,
      Colors.white.withOpacity(0.9),
      Colors.white.withOpacity(0.8),
      Colors.white.withOpacity(0.7),
      Colors.white.withOpacity(0.6),
      Colors.white.withOpacity(0.5),
      Colors.white.withOpacity(0.4),
      Colors.white.withOpacity(0.3),
      Colors.white.withOpacity(0.2),
      Colors.white.withOpacity(0.1),
      Colors.white.withOpacity(0.0),
    ],
    stops: const [
      0.0,
      0.1,
      0.2,
      0.3,
      0.4,
      0.5,
      0.6,
      0.7,
      0.8,
      0.9,
      1.0,
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
