import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/app_top_bar.dart';
import '../../../core/widgets/coming_soon.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/state_views.dart';
import '../../../shared/models/destination.dart';
import '../../../shared/providers/user_provider.dart';
import '../application/home_providers.dart';
import '../data/home_repository.dart';
import 'widgets/ai_journey_composer.dart';
import 'widgets/destination_card.dart';
import 'widgets/greeting_header.dart';
import 'widgets/popular_place_tile.dart';
import 'widgets/recent_trip_card.dart';

/// Home screen from the Figma design (node 1:53).
/// The bottom navigation bar is added in Phase 5.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final homeContent = ref.watch(homeContentProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              onNotificationsPressed: () =>
                  showComingSoon(context, 'Notifications'),
            ),
            Expanded(
              child: homeContent.when(
                loading: () => const LoadingState(),
                error: (error, stackTrace) => ErrorState(
                  message: "We couldn't load your travel ideas right now.",
                  onRetry: () => ref.invalidate(homeContentProvider),
                ),
                data: (content) =>
                    _HomeBody(firstName: user.firstName, content: content),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.firstName, required this.content});

  final String firstName;
  final HomeContent content;

  static const double _sectionGap = 40;
  static const double _itemGap = 16;

  @override
  Widget build(BuildContext context) {
    void comingSoon(String feature) => showComingSoon(context, feature);

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Section(child: GreetingHeader(firstName: firstName)),
          const SizedBox(height: _sectionGap),
          _Section(
            child: AiJourneyComposer(
              onPlanTrip: () => comingSoon('AI trip planning'),
            ),
          ),
          const SizedBox(height: _sectionGap),
          _Section(
            child: SectionHeader(
              title: 'Explore nearby destinations',
              actionLabel: 'See all',
              onAction: () => comingSoon('The full destination list'),
            ),
          ),
          const SizedBox(height: _itemGap),
          if (content.nearbyDestinations.isEmpty)
            const _Section(
              child: EmptyState(message: 'No nearby destinations yet.'),
            )
          else
            _NearbyDestinations(
              destinations: content.nearbyDestinations,
              onTapDestination: () => comingSoon('Destination details'),
            ),
          const SizedBox(height: _sectionGap),
          _Section(
            child: SectionHeader(
              title: 'Popular places',
              actionLabel: 'See all',
              onAction: () => comingSoon('The full places list'),
            ),
          ),
          const SizedBox(height: _itemGap),
          _Section(
            child: content.popularPlaces.isEmpty
                ? const EmptyState(message: 'No popular places yet.')
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _withGaps(
                      content.popularPlaces
                          .map(
                            (place) => PopularPlaceTile(
                              place: place,
                              onTap: () => comingSoon('Place details'),
                            ),
                          )
                          .toList(),
                      _itemGap,
                    ),
                  ),
          ),
          const SizedBox(height: _sectionGap),
          _Section(
            child: SectionHeader(
              title: 'Recent trips',
              actionLabel: 'History',
              onAction: () => comingSoon('Trip history'),
            ),
          ),
          const SizedBox(height: _itemGap),
          _Section(
            child: content.recentTrips.isEmpty
                ? const EmptyState(message: 'No recent trips yet.')
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: _withGaps(
                      content.recentTrips
                          .map(
                            (trip) => RecentTripCard(
                              trip: trip,
                              onViewItinerary: () =>
                                  comingSoon('The itinerary view'),
                            ),
                          )
                          .toList(),
                      _itemGap,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: child,
    );
  }
}

class _NearbyDestinations extends StatelessWidget {
  const _NearbyDestinations({
    required this.destinations,
    required this.onTapDestination,
  });

  final List<Destination> destinations;
  final VoidCallback onTapDestination;

  static const double _listHeight = 292;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _listHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: destinations.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) => DestinationCard(
          destination: destinations[index],
          onTap: onTapDestination,
        ),
      ),
    );
  }
}

List<Widget> _withGaps(List<Widget> items, double gap) {
  final result = <Widget>[];
  for (var i = 0; i < items.length; i++) {
    if (i > 0) {
      result.add(SizedBox(height: gap));
    }
    result.add(items[i]);
  }
  return result;
}
