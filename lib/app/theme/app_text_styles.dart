import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Text styles taken from the Figma design.
/// Outfit is used for headings; DM Sans is used for body text, buttons, and labels.
class AppTextStyles {
  AppTextStyles._();

  /// Hero heading: Outfit SemiBold 32, letter spacing -0.8, line height 40.
  static TextStyle get heading1 => GoogleFonts.outfit(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    height: 1.25,
    letterSpacing: -0.8,
    color: AppColors.ink,
  );

  /// App name on the splash screen (white version of heading1).
  static TextStyle get splashTitle => heading1.copyWith(color: AppColors.white);

  /// Splash tagline: DM Sans 16, line height 24, #E1E3E4.
  static TextStyle get tagline => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textOnDark,
  );

  /// Small version label: DM Sans Medium 11, letter spacing 0.22, line height 14.
  static TextStyle get versionLabel => GoogleFonts.dmSans(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 14 / 11,
    letterSpacing: 0.22,
    color: AppColors.textOnDark,
  );

  /// Onboarding wordmark: Outfit SemiBold 26, letter spacing -0.26, line height 32.
  static TextStyle get wordmark => GoogleFonts.outfit(
    fontSize: 26,
    fontWeight: FontWeight.w600,
    height: 32 / 26,
    letterSpacing: -0.26,
    color: AppColors.ink,
  );

  /// Onboarding heading: Outfit SemiBold 32, letter spacing -0.64, line height 40.
  static TextStyle get onboardingHeading => GoogleFonts.outfit(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    height: 1.25,
    letterSpacing: -0.64,
    color: AppColors.ink,
  );

  /// Body copy: DM Sans 16, line height 24, #45464D.
  static TextStyle get bodyText => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textBody,
  );

  /// "Skip" link: DM Sans 16, line height 24, #45464D.
  static TextStyle get skipLabel => bodyText;

  /// Button label: DM Sans 16, line height 24, white.
  static TextStyle get buttonLabel => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.white,
  );

  /// Tag label: DM Sans Medium 11, letter spacing 0.22, line height 14, white.
  static TextStyle get tagLabel => GoogleFonts.dmSans(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 14 / 11,
    letterSpacing: 0.22,
    color: AppColors.white,
  );

  /// Home app bar wordmark: Outfit Bold 26, letter spacing -0.26, line height 32.
  static TextStyle get appBarTitle => GoogleFonts.outfit(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 32 / 26,
    letterSpacing: -0.26,
    color: AppColors.ink,
  );

  /// Home greeting: Outfit Bold 32, letter spacing -0.64, line height 40.
  static TextStyle get greetingHeading => GoogleFonts.outfit(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.64,
    color: AppColors.ink,
  );

  /// Section title: Outfit Bold 20, line height 26.
  static TextStyle get sectionTitle => GoogleFonts.outfit(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 26 / 20,
    color: AppColors.ink,
  );

  /// Card title: Outfit Bold 16, line height 22.
  static TextStyle get cardTitle => GoogleFonts.outfit(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 22 / 16,
    color: AppColors.ink,
  );

  /// Prompt text inside the composer: DM Sans 16, line height 24, #191C1D.
  static TextStyle get promptText => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textPrimary,
  );

  /// Teal link text such as "See all": DM Sans 16, line height 24, #00677D.
  static TextStyle get linkLabel => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.brandTeal,
  );

  /// Bold teal label such as "Free entry": DM Sans Bold 16, line height 24.
  static TextStyle get linkLabelBold => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.5,
    color: AppColors.brandTeal,
  );

  /// Rating number on the destination card: DM Sans Bold 16, line height 24.
  static TextStyle get ratingLabel => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.5,
    color: AppColors.ink,
  );

  /// Secondary button label (dark text on light background): DM Sans 16.
  static TextStyle get secondaryButtonLabel => GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.ink,
  );

  /// Text theme used by MaterialApp, so future screens can use
  /// Theme.of(context).textTheme instead of hardcoded styles.
  static TextTheme textTheme() {
    return TextTheme(
      headlineLarge: heading1,
      headlineSmall: GoogleFonts.outfit(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.3,
        color: AppColors.textPrimary,
      ),
      titleMedium: GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        height: 1.375,
        color: AppColors.textPrimary,
      ),
      bodyLarge: GoogleFonts.dmSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: AppColors.textBody,
      ),
      bodySmall: GoogleFonts.dmSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 16 / 12,
        color: AppColors.textBody,
      ),
      labelSmall: GoogleFonts.dmSans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 14 / 11,
        letterSpacing: 0.22,
        color: AppColors.textBody,
      ),
    );
  }
}
