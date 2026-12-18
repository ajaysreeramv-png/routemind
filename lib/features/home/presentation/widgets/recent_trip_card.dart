import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/assets/app_assets.dart';
import '../../../../core/utils/money_format.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../shared/models/recent_trip.dart';

/// Card from the Figma "Recent trips" section with a "View Itinerary" button.
class RecentTripCard extends StatelessWidget {
  const RecentTripCard({
    super.key,
    required this.trip,
    required this.onViewItinerary,
  });

  final RecentTrip trip;
  final VoidCallback onViewItinerary;

  @override
  Widget build(BuildContext context) {
    final summary =
        '${trip.statusLabel} \u2022 ${trip.stopCount} stops, ${formatInr(trip.spentInr)} spent';

    return AppCard(
      padding: const EdgeInsets.all(25),
      borderOpacity: 0.2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 41.7,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.cyan.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  AppAssets.homeMapIcon,
                  width: 24,
                  height: 32,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(trip.title, style: AppTextStyles.cardTitle),
                    const SizedBox(height: 4),
                    Text(summary, style: AppTextStyles.bodyText),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _ViewItineraryButton(onPressed: onViewItinerary),
        ],
      ),
    );
  }
}

class _ViewItineraryButton extends StatelessWidget {
  const _ViewItineraryButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.chip,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          width: double.infinity,
          height: 40,
          child: Center(
            child: Text(
              'View Itinerary',
              style: AppTextStyles.secondaryButtonLabel,
            ),
          ),
        ),
      ),
    );
  }
}
