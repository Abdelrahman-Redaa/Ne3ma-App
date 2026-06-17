import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../utils/json_parser.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.fallback,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    if (!isNetworkUrl(imageUrl)) {
      return fallback ?? const SizedBox.shrink();
    }

    final image = CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, url) => SizedBox(
        width: width,
        height: height,
        child: const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
      errorWidget: (context, url, error) =>
          fallback ?? const SizedBox.shrink(),
    );

    if (borderRadius == null) return image;

    return ClipRRect(
      borderRadius: borderRadius!,
      child: image,
    );
  }
}

class AppMediaImage extends StatelessWidget {
  const AppMediaImage({
    super.key,
    this.imageUrl,
    this.assetPath,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.fallback,
  });

  final String? imageUrl;
  final String? assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    if (isNetworkUrl(imageUrl)) {
      return AppNetworkImage(
        imageUrl: imageUrl!,
        width: width,
        height: height,
        fit: fit,
        borderRadius: borderRadius,
        fallback: fallback,
      );
    }

    if (assetPath != null && assetPath!.isNotEmpty) {
      final image = Image.asset(
        assetPath!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            fallback ?? const SizedBox.shrink(),
      );

      if (borderRadius == null) return image;
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }

    return fallback ?? const SizedBox.shrink();
  }
}
