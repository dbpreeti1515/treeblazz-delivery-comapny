import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../constant/app_images.dart';
import '../shimmer/app_shimmer_effect.dart';

class AppCacheImage extends StatelessWidget {
  const AppCacheImage({
    super.key,
    required this.image,
    this.isNetworkImage = false,
    this.overlayColor,
    this.width = 56,
    this.height = 56,
    this.fit = BoxFit.cover,
    this.onDoubleTap,
    this.errorWidget,
    this.padding,
    this.isCircle = false,
    this.borderRadius,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final double width;
  final double height;
  final VoidCallback? onDoubleTap;
  final Widget? errorWidget;
  final EdgeInsetsGeometry? padding;
  final bool isCircle;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    Widget img = isNetworkImage
        ? CachedNetworkImage(
            imageUrl: image,
            width: width,
            height: height,
            fit: fit,
            color: overlayColor,
            progressIndicatorBuilder: (_, __, ___) => AppShimerEffect(
              width: width,
              height: height,
              radius: 0,
            ),
            errorWidget: (_, __, ___) =>
                errorWidget ?? Image.asset(AppImages.user),
          )
        : Image.asset(
            AppImages.user,
            width: width,
            height: height,
            fit: fit,
            color: overlayColor,
          );

    return GestureDetector(
      onDoubleTap: onDoubleTap,
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: isCircle
            ? ClipOval(child: img)
            : ClipRRect(
                borderRadius: borderRadius ?? BorderRadius.circular(12),
                child: img,
              ),
      ),
    );
  }
}
