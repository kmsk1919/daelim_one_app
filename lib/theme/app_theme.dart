import 'package:flutter/material.dart';

/// Service Desk 앱 공통 색상 / 테마
/// PC 웹 서비스데스크 화면(다크 네이비 + 블루 포인트)을 기준으로 정의했습니다.
class AppColors {
  AppColors._();

  static const background = Color(0xFF0B0F1A);
  static const card = Color(0xFF131A2B);
  static const cardBorder = Color(0xFF232B40);
  static const inputFill = Color(0xFF1C2436);
  static const inputBorder = Color(0xFF2C3650);

  static const textPrimary = Color(0xFFF2F4F8);
  static const textSecondary = Color(0xFF8A93A8);
  static const textHint = Color(0xFF5B6478);

  static const primaryBlue = Color(0xFF2E6BF2);
  static const primaryBlueDark = Color(0xFF14336B);
  static const primaryBlueLight = Color(0xFF4E8CFF);

  static const gradientBanner = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1D3F8F), Color(0xFF3D6FE0)],
  );

  static const logoGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3D6FE0), Color(0xFF6C4CE0)],
  );

  // 요청 상태 뱃지 색상
  static const statusWaiting = Color(0xFFE0A72E); // 대기
  static const statusInProgress = Color(0xFF3D8BFF); // 진행중
  static const statusDone = Color(0xFF3FC777); // 완료
  static const statusHold = Color(0xFFE05656); // 보류
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryBlue,
      brightness: Brightness.dark,
      primary: AppColors.primaryBlue,
    ).copyWith(background: AppColors.background),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.textPrimary),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inputFill,
      hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 13),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.inputBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.primaryBlueLight),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle:
            const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
