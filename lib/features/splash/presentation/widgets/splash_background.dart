import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';

/// Full-screen gradient with two blurred glow circles (Figma nodes 1:4 and 1:5).
class SplashBackground extends StatelessWidget {
  const SplashBackground({super.key});

  // CSS gradient at 114 degrees, approximated with Flutter alignments.
  static const LinearGradient _gradient = LinearGradient(
    begin: Alignment(-0.91, -0.41),
    end: Alignment(0.91, 0.41),
    colors: [AppColors.ink, AppColors.navy, AppColors.brandTeal],
    stops: [0.0, 0.5, 1.0],
  );

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(gradient: _gradient),
          child: SizedBox.expand(),
        ),
        Positioned(
          left: -96,
          top: -96,
          width: 288,
          height: 288,
          child: _GlowCircle(color: AppColors.brandTeal, opacity: 0.2),
        ),
        Positioned(
          right: -96,
          bottom: -96,
          width: 320,
          height: 320,
          child: _GlowCircle(color: AppColors.glowCyan, opacity: 0.1),
        ),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({required this.color, required this.opacity});

  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    // The Figma design uses a 64px CSS blur, approximated here as a sigma of 64.
    return ImageFiltered(
      imageFilter: ImageFilter.blur(sigmaX: 64, sigmaY: 64),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: opacity),
        ),
      ),
    );
  }
}
