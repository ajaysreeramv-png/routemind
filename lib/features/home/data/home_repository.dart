import '../../../shared/models/destination.dart';
import '../../../shared/models/popular_place.dart';
import '../../../shared/models/recent_trip.dart';
import 'home_mock_data.dart';

/// Everything the Home screen shows, loaded together.
class HomeContent {
  const HomeContent({
    required this.nearbyDestinations,
    required this.popularPlaces,
    required this.recentTrips,
  });

  final List<Destination> nearbyDestinations;
  final List<PopularPlace> popularPlaces;
  final List<RecentTrip> recentTrips;
}

/// Source of Home screen data. A backend-backed version replaces the mock later.
abstract class HomeRepository {
  Future<HomeContent> fetchHomeContent();
}

/// Returns realistic sample data until the backend is connected.
class MockHomeRepository implements HomeRepository {
  const MockHomeRepository();

  @override
  Future<HomeContent> fetchHomeContent() async {
    return const HomeContent(
      nearbyDestinations: HomeMockData.nearbyDestinations,
      popularPlaces: HomeMockData.popularPlaces,
      recentTrips: HomeMockData.recentTrips,
    );
  }
}
