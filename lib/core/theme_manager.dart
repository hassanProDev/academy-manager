

import 'package:academy_manager/core/color_manager.dart';
import 'package:flutter/material.dart';

class AppTheming{
  ThemeData lightTheme=ThemeData(
useMaterial3: false,
    fontFamily: 'Poppins',
    scaffoldBackgroundColor: ColorManager.whiteColor,
    appBarTheme: const AppBarTheme(
      titleTextStyle: TextStyle(fontFamily: 'Poppins'),
      backgroundColor: ColorManager.whiteColor,
      centerTitle: true,
      iconTheme: IconThemeData(
          color: ColorManager.orangeColor
      ),
    ),
    floatingActionButtonTheme:const FloatingActionButtonThemeData(
      backgroundColor: ColorManager.primaryColor
    )
  );
}