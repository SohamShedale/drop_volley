import 'package:material_ui/material_ui.dart';

/// Application color tokens and design system semantics.
///
/// Registered as [ThemeExtension] on [ThemeData] to support theme switching
/// and animated color transitions between light and dark modes.
///
/// Access value in the widget tree using:
/// ```dart
/// Theme.of(context).extension<AppColors>()?.surfaceDefault;
/// ```
@immutable
final class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surfaceDefault,
    required this.surfaceElevated,
    required this.surfaceVariant,
    required this.contentPrimary,
    required this.contentSecondary,
    required this.contentMuted,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.borderDefault,
    required this.borderSubtle,
    required this.statusLive,
    required this.statusSuccess,
    required this.statusWarning,
    required this.statusError,
    required this.navigationBackground,
  });

  final Color background;
  final Color surfaceDefault;
  final Color surfaceElevated;
  final Color surfaceVariant;
  final Color contentPrimary;
  final Color contentSecondary;
  final Color contentMuted;
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color borderDefault;
  final Color borderSubtle;
  final Color statusLive;
  final Color statusSuccess;
  final Color statusWarning;
  final Color statusError;
  final Color navigationBackground;

  static const dark = AppColors(
    background: Color(0xFF131313),
    surfaceDefault: Color(0xFF201F1F),
    surfaceElevated: Color(0xFF2A2A2A),
    surfaceVariant: Color(0xFF201F1F),
    contentPrimary: Color(0xFFE5E2E1),
    contentSecondary: Color(0xFFBCC8B9),
    contentMuted: Color(0xFFA1A1AA),
    primary: Color(0xFF4BE277),
    onPrimary: Color(0xFF003915),
    secondary: Color(0xFF2E2A28),
    onSecondary: Color(0xFFBCC8B9),
    borderDefault: Color(0xFF869585),
    borderSubtle: Color(0xFF262626),
    statusLive: Color(0xFF00E676),
    statusSuccess: Color(0xFF22C55E),
    statusWarning: Color(0xFFFFAB40),
    statusError: Color(0xFFFFB4AB),
    navigationBackground: Color(0xFF28282A),
  );

  static const light = AppColors(
    background: Color(0xFFF2F2F7),
    surfaceDefault: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFF0F1F4),
    contentPrimary: Color(0xFF000000),
    contentSecondary: Color(0xFF3F3F46),
    contentMuted: Color(0xFF666666),
    primary: Color(0xFF16A34A),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFFE4E7EB),
    onSecondary: Color(0xFF18181B),
    borderDefault: Color(0xFFC8CDD5),
    borderSubtle: Color(0xFFE2E4E9),
    statusLive: Color(0xFF16A34A),
    statusSuccess: Color(0xFF16A34A),
    statusWarning: Color(0xFFF59E0B),
    statusError: Color(0xFFDC2626),
    navigationBackground: Color(0xFFFFFFFF),
  );

  @override
  AppColors copyWith({
    Color? background,
    Color? surfaceDefault,
    Color? surfaceElevated,
    Color? surfaceVariant,
    Color? contentPrimary,
    Color? contentSecondary,
    Color? contentMuted,
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? borderDefault,
    Color? borderSubtle,
    Color? statusLive,
    Color? statusSuccess,
    Color? statusWarning,
    Color? statusError,
    Color? navigationBackground,
  }) {
    return AppColors(
      background: background ?? this.background,
      surfaceDefault: surfaceDefault ?? this.surfaceDefault,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      contentPrimary: contentPrimary ?? this.contentPrimary,
      contentSecondary: contentSecondary ?? this.contentSecondary,
      contentMuted: contentMuted ?? this.contentMuted,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      borderDefault: borderDefault ?? this.borderDefault,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      statusLive: statusLive ?? this.statusLive,
      statusSuccess: statusSuccess ?? this.statusSuccess,
      statusWarning: statusWarning ?? this.statusWarning,
      statusError: statusError ?? this.statusError,
      navigationBackground: navigationBackground ?? this.navigationBackground,
    );
  }

  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t) ?? background,
      surfaceDefault: Color.lerp(surfaceDefault, other.surfaceDefault, t) ?? surfaceDefault,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t) ?? surfaceElevated,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t) ?? surfaceVariant,
      contentPrimary: Color.lerp(contentPrimary, other.contentPrimary, t) ?? contentPrimary,
      contentSecondary: Color.lerp(contentSecondary, other.contentSecondary, t) ?? contentSecondary,
      contentMuted: Color.lerp(contentMuted, other.contentMuted, t) ?? contentMuted,
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t) ?? onPrimary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t) ?? onSecondary,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t) ?? borderDefault,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t) ?? borderSubtle,
      statusLive: Color.lerp(statusLive, other.statusLive, t) ?? statusLive,
      statusSuccess: Color.lerp(statusSuccess, other.statusSuccess, t) ?? statusSuccess,
      statusWarning: Color.lerp(statusWarning, other.statusWarning, t) ?? statusWarning,
      statusError: Color.lerp(statusError, other.statusError, t) ?? statusError,
      navigationBackground: Color.lerp(navigationBackground, other.navigationBackground, t) ?? navigationBackground,
    );
  }
}
