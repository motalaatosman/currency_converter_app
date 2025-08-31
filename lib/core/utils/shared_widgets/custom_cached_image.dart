import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomCachedImage extends StatelessWidget {
  final String imgUrl;
  final BoxFit? boxFit;

  const CustomCachedImage({required this.imgUrl, this.boxFit, super.key});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imgUrl,
      fit: boxFit ?? BoxFit.cover,
      placeholderFadeInDuration: const Duration(seconds: 1),
      placeholder: (context, url) => const SizedBox(),
      errorWidget: (context, url, error) => const SizedBox(),
    );
  }
}
