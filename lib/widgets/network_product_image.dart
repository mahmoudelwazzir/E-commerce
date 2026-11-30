import 'package:flutter/material.dart';

/// Displays a rounded network image with a fallback placeholder on load failure.
class NetworkProductImage extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final double fallbackIconSize;

  const NetworkProductImage({
    super.key,
    required this.imageUrl,
    required this.width,
    required this.height,
    this.fallbackIconSize = 30,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          height: height,
          color: Colors.grey.shade200,
          child: Icon(
            Icons.image_outlined,
            size: fallbackIconSize,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
