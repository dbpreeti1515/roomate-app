import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/constant/app_colors.dart';
import '../core/utils/pref_utils.dart';
import '../core/utils/size_utils.dart';

LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.
class ThemeHelper {

  // The current app theme
  //final _appTheme = PrefUtils().getThemeData();

  // A map of custom color themes supported by the app
  // final Map<String, LightCodeColors> _supportedCustomColor = {
  //   'lightCode': LightCodeColors(),
  // };

  // final Map<String, ColorScheme> _supportedColorScheme = {
  //   'lightCode': ColorSchemes.primaryColorScheme,
  // };

  /// Change the theme of the app theme to [newTheme]

  void changeTheme(String newTheme) {
    PrefUtils().setThemeData(newTheme);
    Get.forceAppUpdate();
  }

  /// Returns the lightCode colors for the current theme.
  LightCodeColors _getThemeColors() {
    return LightCodeColors();
  }

  /// Returns the current theme data.
  ThemeData _getThemeData() {
    var colorScheme = ColorSchemes.primaryColorScheme;
    // _supportedColorScheme[_appTheme] ?? ColorSchemes.primaryColorScheme;
    return ThemeData(
      scaffoldBackgroundColor: AppColor.white,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColor.white,
      ),
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
      textTheme: TextThemes.textTheme(colorScheme),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          shadowColor: colorScheme.primaryContainer.withOpacity(0.1),
          elevation: 4,
          visualDensity: const VisualDensity(
            vertical: -4,
            horizontal: -4,
          ),
          padding: EdgeInsets.zero,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.transparent,
          side: BorderSide(
            color: colorScheme.primary,
            width: 1.h,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          visualDensity: const VisualDensity(
            vertical: -4,
            horizontal: -4,
          ),
          padding: EdgeInsets.zero,
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return colorScheme.primary;
          }
          return AppColor.black.withOpacity(0.4);
        }),
        visualDensity: const VisualDensity(
          vertical: -4,
          horizontal: -4,
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return colorScheme.primary;
          }
          return Colors.transparent;
        }),
        side: BorderSide(
          color: AppColor.black,
          width: 1,
        ),
        visualDensity: const VisualDensity(
          vertical: -4,
          horizontal: -4,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: appTheme.gray10001,
        thickness: 1,
        space: 1,
      ),
    );
  }

  /// Returns the primary colors for the current theme.
  LightCodeColors themeColor() => _getThemeColors();

  /// Returns the current theme data.
  ThemeData themeData() => _getThemeData();


}

/// Class containing the supported text theme styles.
class TextThemes {
  static TextTheme textTheme(ColorScheme colorScheme) {
    // final double screenWidth = MediaQuery
    //     .of(context)
    //     .size
    //     .width;
    return TextTheme(
      bodyLarge: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 16, // Dynamically set font size (16)
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 14, // Dynamically set font size (14)
        fontWeight: FontWeight.w400,
      ),
      bodySmall: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 12, // Dynamically set font size (12)
        fontWeight: FontWeight.w400,
      ),
      headlineLarge: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 30, // Dynamically set font size (30)
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 24, // Dynamically set font size (24)
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 20, // Dynamically set font size (20)
        fontWeight: FontWeight.w700,
      ),
      labelLarge: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 12, // Dynamically set font size (12)
        fontWeight: FontWeight.w500,
      ),
      labelMedium: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 12, // Dynamically set font size (12)
        fontWeight: FontWeight.w400,
      ),
      titleLarge: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 18, // Dynamically set font size (18)
        fontWeight: FontWeight.w500,
      ),
      titleMedium: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 16, // Dynamically set font size (16)
        fontWeight: FontWeight.w500,
      ),
      titleSmall: GoogleFonts.poppins(
        color: AppColor.black,
        fontSize: 14, // Dynamically set font size (14)
        fontWeight: FontWeight.w500,
      ),


      // commented by tushar :
      // bodyLarge: TextStyle(
      // color: AppColor.black,
      // fontSize: 16,//16
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w400,
      // ),
      // bodyMedium: TextStyle(
      // color: AppColor.black,
      // fontSize: 14,//14
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w400,
      // ),
      // bodySmall: TextStyle(
      // color: AppColor.black,
      // fontSize: 12, //12
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w400,
      // ),
      // headlineLarge: TextStyle(
      // color: AppColor.black,
      // fontSize: 30, //30
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w700,
      // ),
      // headlineMedium: TextStyle(
      // color: AppColor.black,
      // fontSize: 24, //24
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w700,
      // ),
      // headlineSmall: TextStyle(
      // color: AppColor.black,
      // fontSize: 20,//20
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w700,
      // ),
      // labelLarge: TextStyle(
      // color: AppColor.black,
      // fontSize: 12, //12
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w500,
      // ),
      // labelMedium: TextStyle(
      // color: AppColor.black,
      // fontSize: 12, //12
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w400,
      // ),
      // titleLarge: TextStyle(
      // color: AppColor.black,
      // fontSize: 18,//18
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w500,
      // ),
      // titleMedium: TextStyle(
      // color: AppColor.black,
      // fontSize: 16, //16
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w500,
      // ),
      // titleSmall: TextStyle(
      // color: AppColor.black,
      // fontSize: mediaQueryData.size.width * 0.036, //14
      // fontFamily: 'Poppins',
      // fontWeight: FontWeight.w500,


      // ------------------------------

      // bodyLarge: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.041,//16
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w400,
      // ),
      // bodyMedium: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.036,//14
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w400,
      // ),
      // bodySmall: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.031, //12
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w400,
      // ),
      // headlineLarge: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.075, //30
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w700,
      // ),
      // headlineMedium: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.061, //24
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w700,
      // ),
      // headlineSmall: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.051,//20
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w700,
      // ),
      // labelLarge: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.031, //12
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w500,
      // ),
      // labelMedium: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.031, //12
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w400,
      // ),
      // titleLarge: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.046,//18
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w500,
      // ),
      // titleMedium: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.041, //16
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w500,
      // ),
      // titleSmall: TextStyle(
      //   color: AppColor.black,
      //   fontSize: mediaQueryData.size.width * 0.036, //14
      //   fontFamily: 'Poppins',
      //   fontWeight: FontWeight.w500,
      // ),

    );
  }
}

/// Class containing the supported color schemes.
class ColorSchemes {
  static const primaryColorScheme = ColorScheme.light(
    // Primary colors
    primary: Color(0XFF188CA3),
    secondary: Color(0XFFADE8DC),

    primaryContainer: Color(0XFFC33333),
    secondaryContainer: Color(0XFFFFA800),

    // Error colors
    errorContainer: Color(0X2600AA5B),
    onError: Color(0XFFD1D1D6),

    // On colors(text colors)
    onPrimary: Color(0XFF002A45),
    onPrimaryContainer: Color(0X7FFFFFFF),
    background: Color(0XFFFFFAFA),
  );
}

class LightCodeColors {
  // Black
  Color get black900 => const Color(0XFF000000);
  Color get black50 => const Color(0xff212121);

  // White
  Color get white => const Color(0XFFFFFFFF);
  // BlueGrey
  Color get blueGrey100 => const Color(0XFFD9D9D9);
  Color get blueGrey300 => const Color(0XFF8F9BB3);
  Color get blueGrey400 => const Color(0XFF888888);
  Color get blueGrey500 => const Color(0XFF64748B);
  Color get blueGrey700 => const Color(0XFF2F5F72);
  Color get blueGrey70001 => const Color(0XFF3A506B);
  Color get blueGrey70002 => const Color(0XFF475569);
  Color get blueGrey900 => const Color(0XFF1C2541);
  Color get blueGrey90001 => const Color(0XFF2C2C2E);
  Color get blueGrey90002 => const Color(0XFF222B45);
  Color get blueGrey90003 => const Color(0XFF292D32);

  //Deep purple
  Color get deepPurple100 => const Color(0XFFC66EFF);
  Color get deepPurple200 => const Color(0XFF8C69FF);

  //Gray
  Color get gray100 => const Color(0XFFF5F5F5);
  Color get gray10001 => const Color(0XFFEFFCF8);
  Color get gray200 => const Color(0XFFE5E5E5);
  Color get gray300 => const Color(0XFFE6E6E6);
  Color get gray400 => const Color(0XFFC2C2C2);
  Color get gray500 => const Color(0XFFAAAAAA);
  Color get gray700 => const Color(0XFF5E5E5F);
  Color get gray70001 => const Color(0XFF666668);
  Color get gray70002 => const Color(0XFF5E5F60);

  //Green
  Color get green500 => const Color(0XFF34C759);

  //Indigo
  Color get indigo50 => const Color(0XFFE6E5EB);
  Color get indigo5001 => const Color(0XFFE6EAEE);

  //Red
  Color get red500 => const Color(0XFFEA335);
  Color get red700 => const Color(0XFFFF0000);

  //Teal
  Color get teal100 => const Color(0XFFADE8DC);
  Color get teal400 => const Color(0XFF30ADAA);
  Color get teal500 => const Color(0XFF00A081);
  Color get teal700 => const Color(0XFF0099045);
  Color get tealA700 => const Color(0XFF00CBF0EB);

//Tealf
  Color get tealF1 => const Color(0XFFCBF0EB);
}
