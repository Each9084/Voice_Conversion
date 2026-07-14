import 'dart:ui';

import 'package:flutter/material.dart';

class AppTheme {

  //
  static ThemeData get lightTheme{
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: Colors.black,
      scaffoldBackgroundColor: const Color(0xFFF6F6F6),//这个是极简的浅灰
      colorScheme: ColorScheme.light(
        primary: Colors.black,
        secondary: Color(0xFF276EF1),//uber的拿种蓝色 用来作为核心的交互
        surface: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
    );
  }

  static ThemeData get darkTheme{
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: Colors.white,
      scaffoldBackgroundColor: const Color(0xFF000000),
      colorScheme: const ColorScheme.dark(
        primary: Colors.white,
        secondary: Color(0xFF276EF1),
        surface: Color(0xFF1F1F1F),// 深灰for卡片
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
      ),
    );
  }

}