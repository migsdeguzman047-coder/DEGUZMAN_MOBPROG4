import 'package:material_ui/material_ui.dart';

import '../constants.dart';

bool _isNetworkPath(String path) {
  final p = path.trim().toLowerCase();
  return p.startsWith('http://') || p.startsWith('https://');
}

/// Shows an asset image OR a network image (http/https).
/// If [path] is null/empty, or the image fails to load, [fallback] is shown.
Widget smartImage(
  String? path, {
  required Widget fallback,
  BoxFit fit = BoxFit.cover,
}) {
  if (path == null || path.trim().isEmpty) return fallback;
  final p = path.trim();

  if (_isNetworkPath(p)) {
    return Image.network(
      p,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => fallback,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
    );
  }
  return Image.asset(
    p,
    fit: fit,
    errorBuilder: (context, error, stackTrace) => fallback,
  );
}

/// Grey box with a broken-image icon (used as fallback).
class ImagePlaceholder extends StatelessWidget {
  const ImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: const Icon(
        Icons.broken_image_outlined,
        size: 36,
        color: Colors.grey,
      ),
    );
  }
}

/// 16:9 post picture. Works with asset path or network URL.
class PostImage extends StatelessWidget {
  const PostImage({super.key, this.assetPath, this.aspectRatio = 16 / 9});

  final String? assetPath;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: smartImage(assetPath, fallback: const ImagePlaceholder()),
    );
  }
}

/// Round avatar. Works with asset path or network URL.
/// Fallback: first letter of [fallbackText], or a person icon.
class SmartAvatar extends StatelessWidget {
  const SmartAvatar({
    super.key,
    this.imagePath,
    required this.radius,
    this.fallbackText,
  });

  final String? imagePath;
  final double radius;
  final String? fallbackText;

  @override
  Widget build(BuildContext context) {
    final hasText = fallbackText != null && fallbackText!.trim().isNotEmpty;
    final fallback = Center(
      child: hasText
          ? Text(
              fallbackText!.trim()[0].toUpperCase(),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: radius * 0.9,
              ),
            )
          : Icon(Icons.person, color: Colors.white, size: radius),
    );

    final hasImage = imagePath != null && imagePath!.trim().isNotEmpty;

    return CircleAvatar(
      radius: radius,
      backgroundColor: fbLightPrimary,
      child: hasImage
          ? ClipOval(
              child: SizedBox(
                width: radius * 2,
                height: radius * 2,
                child: smartImage(imagePath, fallback: fallback),
              ),
            )
          : fallback,
    );
  }
}
