import '../../../core/assets/app_assets.dart';
import '../../../shared/models/destination.dart';
import '../../../shared/models/image_crop.dart';
import '../../../shared/models/popular_place.dart';
import '../../../shared/models/recent_trip.dart';

/// Sample content for the Home screen, taken from the Figma design.
/// Replaced by backend data in a later phase.
class HomeMockData {
  HomeMockData._();

  static const ImageCrop _cardCrop = ImageCrop(left: -0.069, width: 1.1381);
  static const ImageCrop _kodaikanalCrop = ImageCrop(
    top: -0.9434,
    width: 1.0,
    height: 2.8867,
  );
  static const ImageCrop _thumbnailCrop = ImageCrop(
    left: -0.4176,
    width: 1.8351,
  );

  static const List<Destination> nearbyDestinations = <Destination>[
    Destination(
      id: 'mahabalipuram',
      name: 'Mahabalipuram',
      description: 'Ancient shore temples & breeze',
      rating: 4.8,
      meta: '45 min away \u2022 3 spots mapped',
      imageAsset: AppAssets.homeMahabalipuramPhoto,
      imageCrop: _cardCrop,
    ),
    Destination(
      id: 'pondicherry',
      name: 'Pondicherry',
      description: 'French colonial lanes & cafes',
      rating: 4.9,
      meta: '2.5 hours away \u2022 8 spots mapped',
      imageAsset: AppAssets.homePondicherryPhoto,
      imageCrop: _cardCrop,
    ),
    Destination(
      id: 'kodaikanal',
      name: 'Kodaikanal',
      description: 'Mist-covered hills & lakes',
      rating: 4.7,
      meta: 'Weekend trip \u2022 12 spots mapped',
      imageAsset: AppAssets.homeKodaikanalPhoto,
      imageCrop: _kodaikanalCrop,
    ),
  ];

  static const List<PopularPlace> popularPlaces = <PopularPlace>[
    PopularPlace(
      id: 'kapaleeshwarar',
      name: 'Kapaleeshwarar Temple',
      area: 'Mylapore',
      description: '7th-century temple dedicated to...',
      highlight: 'Free entry',
      imageAsset: AppAssets.homeKapaleeshwararPhoto,
      imageCrop: _thumbnailCrop,
    ),
    PopularPlace(
      id: 'marina',
      name: 'Marina Beach Walk',
      area: 'Marina',
      description: "World's second-longest natural...",
      highlight: 'Popular sunset spot',
      imageAsset: AppAssets.homeMarinaPhoto,
      imageCrop: _thumbnailCrop,
    ),
  ];

  static const List<RecentTrip> recentTrips = <RecentTrip>[
    RecentTrip(
      id: 'chennai-heritage',
      title: 'Chennai Heritage & Food Trail',
      statusLabel: 'Completed 2 days ago',
      stopCount: 5,
      spentInr: 750,
    ),
  ];
}
