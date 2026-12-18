import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_colors.dart';
import '../../shared/models/image_crop.dart';

/// Shows a bundled image positioned with [crop], so it matches the Figma crop exactly.
/// The parent must give this widget a bounded size.
class CroppedImage extends StatelessWidget {
  const CroppedImage({
    super.key,
    required this.assetPath,
    this.crop = ImageCrop.fill,
    this.semanticLabel,
  });

  final String assetPath;
  final ImageCrop crop;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final frameWidth = constraints.maxWidth;
        final frameHeight = constraints.maxHeight;

        return ClipRect(
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                left: frameWidth * crop.left,
                top: frameHeight * crop.top,
                width: frameWidth * crop.width,
                height: frameHeight * crop.height,
                child: Image.asset(
                  assetPath,
                  fit: BoxFit.fill,
                  semanticLabel: semanticLabel,
                  errorBuilder: (context, error, stackTrace) {
                    return const ColoredBox(color: AppColors.chip);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
