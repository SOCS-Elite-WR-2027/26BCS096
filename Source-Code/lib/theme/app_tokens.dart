import 'package:flutter/material.dart';

/// High-contrast outdoor-readable color palette for SurveyorSight.
class AppColors {
  AppColors._();

  // Brand colors (deepened for strong legibility in bright sunlight)
  static const Color primary = Color(0xFF0B4150);
  static const Color primaryDark = Color(0xFF062730);
  static const Color primarySoft = Color(0xFFE3EFF2);

  static const Color secondary = Color(0xFFC9510C);
  static const Color secondarySoft = Color(0xFFFDEEE5);

  // Neutrals & surfaces
  static const Color background = Color(0xFFF2F5F7);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF8FAFB);

  // Text colors (high contrast on light surfaces)
  static const Color textPrimary = Color(0xFF102027);
  static const Color textSecondary = Color(0xFF3F555F);

  // Borders
  static const Color border = Color(0xFFC4D2D8);
  static const Color borderStrong = Color(0xFF8FA5AE);

  // Semantic feedback
  static const Color success = Color(0xFF1B6B3A);
  static const Color warning = Color(0xFF9A5B00);
  static const Color danger = Color(0xFFA62626);
}

/// Consistent spacing scale (4px baseline grid).
class AppSpacing {
  AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const EdgeInsets pageMobile = EdgeInsets.all(16);
  static const EdgeInsets pageTablet = EdgeInsets.symmetric(
    horizontal: 24,
    vertical: 20,
  );
  static const EdgeInsets pageDesktop = EdgeInsets.symmetric(
    horizontal: 32,
    vertical: 24,
  );
}

/// Shared border radius constants.
class AppRadii {
  AppRadii._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double pill = 24;

  static final BorderRadius card = BorderRadius.circular(md);
  static final BorderRadius hero = BorderRadius.circular(lg);
  static final BorderRadius button = BorderRadius.circular(sm);
  static final BorderRadius input = BorderRadius.circular(sm);
}

/// Shared border helpers for outdoor-visible edges.
class AppBorders {
  AppBorders._();

  static const BorderSide subtle = BorderSide(
    color: AppColors.border,
    width: 1,
  );

  static const BorderSide strong = BorderSide(
    color: AppColors.borderStrong,
    width: 1.5,
  );

  static const BorderSide focused = BorderSide(
    color: AppColors.primary,
    width: 2,
  );

  static const BorderSide active = BorderSide(
    color: AppColors.secondary,
    width: 1.5,
  );
}

/// Responsive layout breakpoints shared across mobile, tablet, and desktop.
class AppBreakpoints {
  AppBreakpoints._();

  static const double tabletMin = 600;
  static const double navRailMin = 720;
  static const double desktopMin = 1024;
  static const double maxContentWidth = 1200;

  static bool isMobile(double width) => width < tabletMin;
  static bool isTablet(double width) =>
      width >= tabletMin && width < desktopMin;
  static bool isDesktop(double width) => width >= desktopMin;

  static EdgeInsets pagePadding(double width) {
    if (isDesktop(width)) return AppSpacing.pageDesktop;
    if (isTablet(width)) return AppSpacing.pageTablet;
    return AppSpacing.pageMobile;
  }

  static int moduleColumns(double width) {
    if (isDesktop(width)) return 3;
    if (isTablet(width)) return 3;
    return 2;
  }

  static int metricColumns(double width) {
    if (width >= tabletMin) return 4;
    return 2;
  }
}
