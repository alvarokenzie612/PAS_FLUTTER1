import 'package:flutter/material.dart';

class MyImageView extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final double borderRadius;
  final BoxFit fit;

  const MyImageView({
    super.key,
    required this.imageUrl,
    this.width = 50,
    this.height = 50,
    this.borderRadius = 8,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        width: width,
        height: height,
        color: const Color(0xFF2C2C2C),
        child: imageUrl.startsWith('http')
            ? Image.network(
                imageUrl,
                width: width,
                height: height,
                fit: fit,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.restaurant,
                    color: Colors.white,
                    size: 40,
                  );
                },
              )
            : imageUrl.isNotEmpty
            ? Image.asset(
                imageUrl,
                width: width,
                height: height,
                fit: fit,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.restaurant,
                    color: Colors.white,
                    size: 40,
                  );
                },
              )
            : const Icon(Icons.restaurant, color: Colors.white, size: 40),
      ),
    );
  }
}
