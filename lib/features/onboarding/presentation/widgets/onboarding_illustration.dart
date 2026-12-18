import 'package:material_ui/material_ui.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/assets/app_assets.dart';

/// Illustration card (288px tall, radius 12) with the "AI Exploration" tag.
/// The image geometry matches Figma: 147.31% of the card width, starting 23.65% left.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({super.key, required this.tagLabel});

  final String tagLabel;

  static const double cardHeight = 288;
  static const double cardRadius = 12;
  static const double imageWidthFactor = 1.4731;
  static const double imageLeftFactor = -0.2365;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;

        return Container(
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(
            color: AppColors.chip,
            borderRadius: BorderRadius.circular(cardRadius),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D000000),
                offset: Offset(0, 1),
                blurRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(cardRadius),
            child: Stack(
              children: [
                Positioned(
                  left: cardWidth * imageLeftFactor,
                  top: 0,
                  width: cardWidth * imageWidthFactor,
                  height: cardHeight,
                  child: Opacity(
                    opacity: 0.9,
                    child: Image.asset(
                      AppAssets.onboardingIllustration,
                      fit: BoxFit.fill,
                      semanticLabel: 'AI exploration illustration',
                      errorBuilder: (context, error, stackTrace) {
                        return const ColoredBox(color: AppColors.chip);
                      },
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  bottom: 16,
                  child: _TagPill(label: tagLabel),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 4),
            blurRadius: 6,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 2),
            blurRadius: 4,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.explore, size: 24, color: Colors.white),
            const SizedBox(width: 4),
            Text(label, style: AppTextStyles.tagLabel),
          ],
        ),
      ),
    );
  }
}
