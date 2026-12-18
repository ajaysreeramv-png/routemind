import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/assets/app_assets.dart';

/// Glass-style circle (96px) holding the compass icon (48px). Figma node 1:8.
class SplashGlassOrb extends StatelessWidget {
  const SplashGlassOrb({super.key});

  static const double size = 96;
  static const double iconSize = 48;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 10),
            blurRadius: 15,
            spreadRadius: -3,
          ),
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 4),
            blurRadius: 6,
            spreadRadius: -4,
          ),
        ],
      ),
      child: ClipOval(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white.withValues(alpha: 0.10),
              border: Border.all(
                color: AppColors.outline.withValues(alpha: 0.30),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned.fill(
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.brandTeal.withValues(alpha: 0.30),
                      ),
                    ),
                  ),
                ),
                SvgPicture.asset(
                  AppAssets.splashCompassIcon,
                  width: iconSize,
                  height: iconSize,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
