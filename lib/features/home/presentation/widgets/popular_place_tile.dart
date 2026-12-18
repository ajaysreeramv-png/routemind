import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/assets/app_assets.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/cropped_image.dart';
import '../../../../shared/models/popular_place.dart';

/// Tile from the Figma "Popular places" list: 80px thumbnail, name, area,
/// one-line description, and a highlight line with an icon.
class PopularPlaceTile extends StatelessWidget {
  const PopularPlaceTile({super.key, required this.place, required this.onTap});

  final PopularPlace place;
  final VoidCallback onTap;

  static const double thumbnailSize = 80;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AppCard(
          padding: const EdgeInsets.all(17),
          borderOpacity: 0.2,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: thumbnailSize,
                  height: thumbnailSize,
                  child: CroppedImage(
                    assetPath: place.imageAsset,
                    crop: place.imageCrop,
                    semanticLabel: place.name,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            place.name,
                            style: AppTextStyles.cardTitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(place.area, style: AppTextStyles.bodyText),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      place.description,
                      style: AppTextStyles.bodyText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppAssets.homeTicketIcon,
                          width: 14,
                          height: 20,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            place.highlight,
                            style: AppTextStyles.linkLabelBold,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SvgPicture.asset(
                          AppAssets.homeChevronIcon,
                          width: 18,
                          height: 28,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
