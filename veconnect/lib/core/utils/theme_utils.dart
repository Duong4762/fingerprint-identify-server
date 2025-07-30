import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:veconnect/gen/app_size.dart';
import 'package:veconnect/generated/assets.gen.dart';

class Palette {
  static const primaryColor = Color(0xFF95BE3C);
  static const primaryColor80 = Color(0xFFACCC67);
  static const primaryColor60 = Color(0xFFA3C67B);
  static const primaryColor50 = Color(0xFFCADF9D);
  static const primaryColor40 = Color(0xFFD5E5B1);
  static const primaryColor20 = Color(0xFFEAF2D8);
  static const primaryColor10 = Color(0xFFF4F8EB);
  static const secondaryColor = Color(0xFFFFC38D);
  static const accentColor = Color(0xFFFF999D);

  static const divideColor = Color(0xFFECECEC);
  static const statusColorSuccess = Color(0xFF64C94A);
  static const statusColorError = Color(0xFFFA5F5F);
  static const statusColorDisable = Color(0xFFD6D4D4);

  static const backgroundColorPink = Color(0xFFFDBFBF);
  static const backgroundColorWhite = Color(0xFFFFFFFF);
  static const backgroundColorWhiteGrey = Color(0xFFFAFAFA);
  static const backgroundColorBanner = Color(0xFFE0ECD3);

  static const textColorPrimary = Color(0xFF161617);
  static const textColorSecondary = Color(0xFFB8B8B8);
  static const textColorGrey = Color(0xFAFAFAFA);
  static const textColorGreyBlue = Color(0xFF2A3042);
  static const textColorDark = Color(0xFF3A3A3A);
  static const textColorGreyPurple = Color(0xFF959091);
  static const textColorButton = Color(0xFF212121);
  static const textColorDarkGrayishPurple = Color(0xFF514B4D);
  static const textColorTitleSmall = Color(0xFF474747);
  static const textColorBottomNavTitle = Color(0xFF035A2D);

  static const backgroundColorTabBar = Color(0xFFFFBDC0);
  static const backgroundColorBasic = Color(0xFFFFFFFF);
  static const backgroundColorOnboarding = Color(0xFFEDEDEF);

  static const greyColor = Color(0xFFEEF0F4);
  static const greyColor2 = Color(0xFFF2F2F2);
  static const borderSideGrey = Color(0xEBEBEBEB);
}

class ThemeUtils {
  ThemeUtils._privateConstructor();

  static final ThemeUtils getInstance = ThemeUtils._privateConstructor();

  ///Public variable
  ThemeData get lightTheme => _lightTheme;

  ///Public variable
  ThemeData get darkTheme => _darkTheme;

  ThemeData get _lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: Assets.font.montserratBlack,
      scaffoldBackgroundColor: _lightColorScheme.background,
      colorScheme: _lightColorScheme,
      datePickerTheme: const DatePickerThemeData(
        backgroundColor: Palette.backgroundColorWhite,
        elevation: 1.0,
      ),
      dialogTheme: const DialogThemeData(backgroundColor: Palette.backgroundColorWhite),
      textTheme: _textTheme,
      dividerTheme: const DividerThemeData(
        color: Palette.divideColor,
        thickness: 1.1,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(style: elevatedButtonStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(style: outlineButtonStyle),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
        surfaceTintColor: Colors.transparent,
      ),
      // textTheme: _textLightTheme,
    );
  }

  /// Comment
  /// parent Theme data set font family
  /// 1. Caption - Use labelLarge instead
  /// 2. Body 2 - Use bodySmall instead
  /// 3. Body 1 - Use body bodyMedium
  /// 4. Body/ Bold - Use bodyLarge with font weight w700
  /// 5. Heading/Sub - Heading - Use headLineSmall
  /// 6. Heading/Heading 3 - Use headlineMedium
  /// 7. Heading/Heading 2 - Use headlineLarge
  TextTheme get _textTheme {
    return TextTheme(
       titleLarge: TextStyle(
         fontWeight: FontWeight.w700,
         fontSize: AppSize.size24,
         color: Palette.textColorPrimary,
         fontFamily: Assets.font.montserratBold
       ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: AppSize.size14,
          color: Palette.textColorGreyPurple,
          fontFamily: Assets.font.montserratRegular
        ),
        titleSmall: TextStyle(
          fontWeight: FontWeight.w300,
          fontSize: AppSize.size12,
          color: Palette.textColorPrimary,
          fontFamily: Assets.font.montserratLight
        ),
        labelLarge: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: AppSize.size12,
          color: Palette.textColorPrimary,
        ),
        bodySmall: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: AppSize.size12,
          color: Palette.textColorPrimary,
          fontFamily: Assets.font.montserratRegular
        ),
        bodyMedium: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: AppSize.size14,
          color: Colors.black,
          fontFamily: Assets.font.montserratMedium
        ),
        bodyLarge: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: AppSize.size16,
          color: Palette.textColorPrimary,
          fontFamily: Assets.font.montserratBold
        ),
        headlineSmall: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: AppSize.size18,
          color: Palette.textColorPrimary,
        ),
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: AppSize.size24,
          color: Palette.textColorPrimary,
        ),
        headlineLarge: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: AppSize.size36,
          color: Palette.textColorPrimary,
        ),
        displayLarge: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: AppSize.size420,
          color: Palette.textColorPrimary,
        ),
        displayMedium: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: AppSize.size32,
          color: Palette.textColorPrimary,
        ),
        displaySmall: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: AppSize.size24,
          color: Palette.textColorPrimary,
        ));
  }

  ThemeData get _darkTheme {
    return ThemeData(
        useMaterial3: true,
        // fontFamily: FontFamily.quicksand,
        datePickerTheme: const DatePickerThemeData(
          elevation: 1.0,
        ),
        scaffoldBackgroundColor: _darkColorScheme.background,
        colorScheme: _darkColorScheme,
        appBarTheme: const AppBarTheme(
            systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light,
        )));
  }

  static final ColorScheme _lightColorScheme = ColorScheme.fromSeed(
      seedColor: Palette.primaryColor,
      brightness: Brightness.light,
      primary: Palette.primaryColor,
      onPrimary: Colors.white,
      onPrimaryContainer: Colors.white,
      secondary: Palette.secondaryColor,
      onSecondaryContainer: Colors.white,
      onError: Palette.statusColorError,
      errorContainer: Colors.white,
      surface: Palette.backgroundColorBasic
  );

  final elevatedButtonStyle = ElevatedButton.styleFrom(
      minimumSize: const Size.fromHeight(kToolbarHeight),
      maximumSize: const Size.fromHeight(kToolbarHeight),
      backgroundColor: Palette.primaryColor,
      foregroundColor: Colors.white);

  final ButtonStyle outlineButtonStyle = OutlinedButton.styleFrom(
    minimumSize: const Size.fromHeight(kToolbarHeight),
    maximumSize: const Size.fromHeight(kToolbarHeight),
    padding: const EdgeInsets.symmetric(horizontal: AppSize.size16),
    side: const BorderSide(width: 1.0, color: Palette.primaryColor),
  );

  final _darkColorScheme = const ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFD0BCFF),
    onPrimary: Color(0xFF381E72),
    primaryContainer: Color(0xFF4F378B),
    onPrimaryContainer: Color(0xFFEADDFF),
    secondary: Color(0xFFCCC2DC),
    onSecondary: Color(0xFF332D41),
    secondaryContainer: Color(0xFF4A4458),
    onSecondaryContainer: Color(0xFFE8DEF8),
    tertiary: Color(0xFFEFB8C8),
    onTertiary: Color(0xFF492532),
    tertiaryContainer: Color(0xFF633B48),
    onTertiaryContainer: Color(0xFFFFD8E4),
    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),
    errorContainer: Color(0xFF8C1D18),
    onErrorContainer: Color(0xFFF9DEDC),
    outline: Color(0xFF938F99),
    surface: Color(0xFF1C1B1F),
    onSurface: Color(0xFFE6E1E5),
    surfaceVariant: Color(0xFF49454F),
    onSurfaceVariant: Color(0xFFCAC4D0),
    inverseSurface: Color(0xFFE6E1E5),
    onInverseSurface: Color(0xFF313033),
    inversePrimary: Color(0xFF6750A4),
    shadow: Color(0xFF000000),
    surfaceTint: Color(0xFFD0BCFF),
    outlineVariant: Color(0xFF49454F),
    scrim: Color(0xFF000000),
  );
}
