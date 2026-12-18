import 'image_crop.dart';

/// A place shown in the Home "Popular places" list.
class PopularPlace {
  const PopularPlace({
    required this.id,
    required this.name,
    required this.area,
    required this.description,
    required this.highlight,
    required this.imageAsset,
    this.imageCrop = ImageCrop.fill,
  });

  final String id;
  final String name;
  final String area;
  final String description;
  final String highlight;
  final String imageAsset;
  final ImageCrop imageCrop;
}
