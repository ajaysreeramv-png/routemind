import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../assets/app_assets.dart';

/// Top app bar from the Figma Home screen: logo, "RouteMind" wordmark,
/// and the notifications button.
class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key, this.onNotificationsPressed});

  final VoidCallback? onNotificationsPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.background,
        boxShadow: [
          BoxShadow(
            color: Color(0x0D000000),
            offset: Offset(0, 1),
            blurRadius: 1,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(AppAssets.homeLogoIcon, width: 24, height: 32),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    'RouteMind',
                    style: AppTextStyles.appBarTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            Semantics(
              button: true,
              label: 'Notifications',
              child: InkWell(
                onTap: onNotificationsPressed,
                borderRadius: BorderRadius.circular(999),
                child: SvgPicture.asset(
                  AppAssets.homeNotificationsIcon,
                  width: 32,
                  height: 43,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
