import 'package:flutter/material.dart';

import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:google_fonts/google_fonts.dart';

extension CustomTheme on ThemeData {
  static ThemeData get light => FlexColorScheme.light(
        scheme: FlexScheme.aquaBlue,
        // usedColors: 4,
        // extensions: const {},
        // surfaceMode: FlexSurfaceMode.highScaffoldLowSurface,
        // blendLevel: 20,
        // appBarStyle: FlexAppBarStyle.background,
        // appBarOpacity: 0.95,
        // tabBarStyle: FlexTabBarStyle.forBackground,
        // swapColors: true,
        // useMaterial3ErrorColors: true,

        keyColors: const FlexKeyColors(
          useKeyColors: true,
          useSecondary: true,
          useTertiary: true,
          keepPrimary: true,
          keepSecondary: true,
          keepTertiary: true,
          keepPrimaryContainer: true,
          keepSecondaryContainer: true,
          keepTertiaryContainer: true,
        ),
        extensions: const <ThemeExtension<dynamic>>{lightBrandTheme},
        fontFamily: GoogleFonts.robotoSlab().fontFamily,
      ).toTheme;

  static ThemeData get dark => FlexThemeData.dark(
        scheme: FlexScheme.green,
        appBarElevation: 0,
        appBarBackground: const Color.fromARGB(255, 37, 37, 37),
        scaffoldBackground: const Color.fromARGB(255, 37, 37, 37),
        fontFamily: GoogleFonts.robotoSlab().fontFamily,
        extensions: <ThemeExtension<dynamic>>{
          darkBrandTheme,
        },
      );
}

class BrandTheme extends ThemeExtension<BrandTheme> {
  const BrandTheme({
    this.brandColor,
  });
  final Color? brandColor;

  @override
  BrandTheme copyWith({
    Color? brandColor,
  }) =>
      BrandTheme(
        brandColor: brandColor ?? this.brandColor,
      );

  @override
  BrandTheme lerp(ThemeExtension<BrandTheme>? other, double t) {
    if (other is! BrandTheme) {
      return this;
    }
    return BrandTheme(
      brandColor: Color.lerp(brandColor, other.brandColor, t),
    );
  }
}

const BrandTheme lightBrandTheme = BrandTheme(
  brandColor: Color.fromARGB(255, 8, 79, 71),
);

const BrandTheme darkBrandTheme = BrandTheme(
  brandColor: Color.fromARGB(255, 167, 227, 218),
);
