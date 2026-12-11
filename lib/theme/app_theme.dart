import 'package:flutter/material.dart';

import '../models/models.dart';

class AppColors {
  const AppColors._();

  static const ink = Color(0xFF0C0E11);
  static const ink2 = Color(0xFF12151A);
  static const ink3 = Color(0xFF191D24);
  static const paper = Color(0xFFEDE7DB);
  static const paperDim = Color(0xFFC7C1B4);
  static const muted = Color(0xFF8A929B);
  static const crimson = Color(0xFFB23A36);
  static const crimsonDeep = Color(0xFF8F2C29);
  static const brass = Color(0xFFB98B4E);
  static const steel = Color(0xFF4C7A8C);
  static const sentinel = Color(0xFF5E8C6A);
  static const coral = Color(0xFFFF4655);

  static const line = Color(0x1FEDE7DB);
  static const lineStrong = Color(0x3DEDE7DB);

  static Color role(AgentRole role) => switch (role) {
    AgentRole.duelista => crimson,
    AgentRole.controlador => steel,
    AgentRole.iniciador => brass,
    AgentRole.centinela => sentinel,
  };
}

class AppText {
  const AppText._();

  static TextStyle display({
    double size = 28,
    FontWeight weight = FontWeight.w700,
    double letterSpacing = 0.4,
    double height = 1.04,
    Color color = AppColors.paper,
  }) => TextStyle(
    fontFamily: 'SairaCondensed',
    fontSize: size,
    fontWeight: weight,
    letterSpacing: letterSpacing,
    height: height,
    color: color,
  );

  static TextStyle body({
    double size = 14,
    FontWeight weight = FontWeight.w400,
    double height = 1.5,
    Color color = AppColors.paperDim,
    double letterSpacing = 0.1,
  }) => TextStyle(
    fontFamily: 'Saira',
    fontSize: size,
    fontWeight: weight,
    height: height,
    color: color,
    letterSpacing: letterSpacing,
  );

  static TextStyle kicker({
    double size = 10.5,
    Color color = AppColors.muted,
    double letterSpacing = 1.8,
  }) => TextStyle(
    fontFamily: 'Saira',
    fontSize: size,
    fontWeight: FontWeight.w600,
    letterSpacing: letterSpacing,
    color: color,
  );
}

ThemeData buildTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  final textTheme = base.textTheme
      .apply(fontFamily: 'Saira')
      .apply(bodyColor: AppColors.paper, displayColor: AppColors.paper);

  const scheme = ColorScheme.dark(
    primary: AppColors.crimson,
    onPrimary: AppColors.paper,
    secondary: AppColors.brass,
    onSecondary: AppColors.ink,
    surface: AppColors.ink2,
    onSurface: AppColors.paper,
    surfaceContainerHighest: AppColors.ink3,
    outline: AppColors.lineStrong,
  );

  return base.copyWith(
    scaffoldBackgroundColor: AppColors.ink,
    colorScheme: scheme,
    textTheme: textTheme,
    dividerColor: AppColors.line,
    splashColor: AppColors.crimson.withValues(alpha: 0.08),
    highlightColor: Colors.transparent,
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.ink2,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      height: 68,
      indicatorColor: AppColors.crimson.withValues(alpha: 0.16),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      labelTextStyle: const WidgetStatePropertyAll(
        TextStyle(
          fontFamily: 'Saira',
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
          color: AppColors.paperDim,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: selected ? AppColors.crimson : AppColors.muted,
          size: 22,
        );
      }),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.ink,
      foregroundColor: AppColors.paper,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: AppText.display(
        size: 20,
        weight: FontWeight.w700,
        letterSpacing: 1.6,
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.ink2,
      selectedColor: AppColors.crimson.withValues(alpha: 0.18),
      disabledColor: AppColors.ink2,
      labelStyle: const TextStyle(
        fontFamily: 'Saira',
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: AppColors.paperDim,
      ),
      secondaryLabelStyle: const TextStyle(
        fontFamily: 'Saira',
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: AppColors.paper,
      ),
      side: const BorderSide(color: AppColors.line),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(2)),
      ),
      showCheckmark: false,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: ZoomPageTransitionsBuilder(),
      },
    ),
  );
}
