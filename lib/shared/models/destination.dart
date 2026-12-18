import 'image_crop.dart';

/// A nearby destination shown in the Home "Explore nearby destinations" row.
class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.description,
    required this.rating,
    required this.meta,
    required this.imageAsset,
    this.imageCrop = ImageCrop.fill,
  });

  final String id;
  final String name;
  final String description;
  final double rating;
  final String meta;
  final String imageAsset;
  final ImageCrop imageCrop;
}
