import 'package:flutter/material.dart';

/// Palette taken from the Food Delivery App Figma design.
class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFFFF7622);
  static const Color dark = Color(0xFF181C2E);
  static const Color grey = Color(0xFFA0A5BA);
  static const Color field = Color(0xFFF0F5FA);
  static const Color background = Color(0xFFFFFFFF);
}

/// Paths to the assets exported from Figma.
class AppAssets {
  const AppAssets._();

  static const String logo = 'assets/images/logo.svg';
  static const String burger = 'assets/images/burger.png';
  static const String pizza = 'assets/images/category_pizza.png';
  static const String avatar = 'assets/images/avatar.png';

  static const String iconHome = 'assets/icons/home.svg';
  static const String iconSearch = 'assets/icons/search.svg';
  static const String iconBack = 'assets/icons/backicon.svg';
  static const String iconStar = 'assets/icons/star.svg';
  static const String iconCar = 'assets/icons/car.svg';
  static const String iconWatch = 'assets/icons/watch.svg';
  static const String iconCross = 'assets/icons/cross.svg';
  static const String iconPlus = 'assets/icons/plus.svg';
  static const String iconMinus = 'assets/icons/minus.svg';
}

ThemeData buildAppTheme() {
  final base = ThemeData(useMaterial3: true);

  return base.copyWith(
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: base.colorScheme.copyWith(
      primary: AppColors.primary,
      surface: AppColors.background,
    ),
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.dark,
      displayColor: AppColors.dark,
    ),
  );
}
