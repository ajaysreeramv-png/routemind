/// Describes how a source image is positioned inside its frame, as fractions
/// of the frame size. These values come from the Figma image geometry.
class ImageCrop {
  const ImageCrop({
    this.left = 0,
    this.top = 0,
    this.width = 1,
    this.height = 1,
  });

  /// Stretches the image to fill the frame exactly.
  static const ImageCrop fill = ImageCrop();

  final double left;
  final double top;
  final double width;
  final double height;
}
