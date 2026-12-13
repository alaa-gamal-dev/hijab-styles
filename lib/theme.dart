import 'package:flutter/material.dart';

/// Soft plum / lavender palette sampled from the reference design.
class AppColors {
  static const plum = Color(0xFF6B4A63);
  static const plumDeep = Color(0xFF4A3149);
  static const ink = Color(0xFF241E28);
  static const inkSoft = Color(0xFF6E6577);
  static const inkMuted = Color(0xFF9A93A6);

  static const cardDark = Color(0xFF97738D);
  static const cardDarkInner = Color(0xFF6D4663);
  static const cardLight = Color(0xFFE7DEF1);
  static const cardLightInner = Color(0xFFD2C4EC);

  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFEEE8F3);
  static const borderStrong = Color(0xFFE2D9EC);

  static const pillActive = Color(0xFFEDE3F2);
  static const blush = Color(0xFFD9A9C4);

  static const bgTop = Color(0xFFF0ECFA);
  static const bgMid = Color(0xFFFAF7FD);
  static const bgBottom = Color(0xFFFFFDFA);

  static const pageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [bgTop, bgMid, bgBottom],
    stops: [0.0, 0.45, 1.0],
  );

  static const cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFFFFF), Color(0xFFFBF8FE)],
  );
}

/// All layout numbers are authored against a 390 pt wide reference screen and
/// multiplied by the current scale factor, so every screen size keeps the same
/// proportions as the design.
class M {
  const M(this.f);

  final double f;

  double call(double v) => v * f;

  // ---- text styles -------------------------------------------------------
  TextStyle get greeting => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 20 * f,
    fontWeight: FontWeight.w700,
    height: 1.12,
    color: AppColors.ink,
  );

  TextStyle get headerSubtitle => TextStyle(
    fontFamily: 'Cairo',
    fontSize: 12.5 * f,
    fontWeight: FontWeight.w400,
    height: 1.2,
    color: AppColors.inkSoft,
  );

  TextStyle get searchHint => TextStyle(
    fontFamily: 'Cairo',
    fontSize: 13.5 * f,
    fontWeight: FontWeight.w400,
    color: AppColors.inkMuted,
  );

  TextStyle get chip => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 13 * f,
    fontWeight: FontWeight.w500,
    height: 1.0,
    color: AppColors.ink,
  );

  TextStyle get chipActive => chip.copyWith(
    color: Colors.white,
    fontWeight: FontWeight.w600,
  );

  TextStyle get sectionTitle => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 17 * f,
    fontWeight: FontWeight.w600,
    height: 1.15,
    color: AppColors.ink,
  );

  TextStyle get sectionAction => TextStyle(
    fontFamily: 'Cairo',
    fontSize: 12.5 * f,
    fontWeight: FontWeight.w500,
    color: AppColors.inkMuted,
  );

  TextStyle get cardTitle => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 19 * f,
    fontWeight: FontWeight.w700,
    height: 1.1,
    color: AppColors.ink,
  );

  TextStyle get cardMeta => TextStyle(
    fontFamily: 'Cairo',
    fontSize: 12.5 * f,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
  );

  TextStyle get tag => TextStyle(
    fontFamily: 'Cairo',
    fontSize: 11 * f,
    fontWeight: FontWeight.w600,
    color: AppColors.plum,
  );

  TextStyle get tileLabel => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 10.5 * f,
    fontWeight: FontWeight.w600,
    height: 1.15,
    color: AppColors.ink,
  );

  TextStyle get navLabel => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 10.5 * f,
    fontWeight: FontWeight.w500,
    height: 1.1,
    color: AppColors.inkMuted,
  );

  TextStyle get navLabelActive => navLabel.copyWith(
    color: AppColors.plum,
    fontWeight: FontWeight.w700,
  );

  TextStyle get body => TextStyle(
    fontFamily: 'Cairo',
    fontSize: 13.5 * f,
    fontWeight: FontWeight.w400,
    height: 1.75,
    color: AppColors.inkSoft,
  );

  TextStyle get bodyStrong => body.copyWith(
    color: AppColors.ink,
    fontWeight: FontWeight.w600,
    height: 1.35,
  );

  TextStyle get screenTitle => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 19 * f,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
  );

  TextStyle get listTitle => TextStyle(
    fontFamily: 'Baloo',
    fontSize: 14.5 * f,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );

  TextStyle get listSub => TextStyle(
    fontFamily: 'Cairo',
    fontSize: 11.5 * f,
    fontWeight: FontWeight.w400,
    color: AppColors.inkMuted,
  );
}

class MetricsScope extends InheritedWidget {
  const MetricsScope({super.key, required this.metrics, required super.child});

  final M metrics;

  static M of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<MetricsScope>();
    return scope?.metrics ?? const M(1);
  }

  @override
  bool updateShouldNotify(MetricsScope oldWidget) => oldWidget.metrics.f != metrics.f;
}
