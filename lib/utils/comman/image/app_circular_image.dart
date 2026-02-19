import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../constant/app_colors.dart';
import '../../constant/app_images.dart';
import '../shimmer/app_shimmer_effect.dart';

class AppCircularImage extends StatelessWidget {
  const AppCircularImage({
    super.key,
    required this.image,
    this.isNetworkImage = false,
    this.overlayColor,
    this.backgroundColor,
    this.width = 56,
    this.height = 56,
    this.fit = BoxFit.cover,
    this.assestImage,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double width;
  final double height;
  final String? assestImage;

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    final w = MediaQuery.sizeOf(context).width;
    return Container(
      width: height,
      height: height,
      decoration: BoxDecoration(
          color: backgroundColor ?? AppColor.greyColor,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(width: 1, color: AppColor.lightGrey)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: isNetworkImage
            ? CachedNetworkImage(
                height: height,
                fit: fit,
                color: overlayColor,
                imageUrl: image,
                progressIndicatorBuilder: (context, url, progress) =>
                    AppShimerEffect(
                  width: w * 0.24,
                  height: h * 0.12,
                  radius: 200,
                ),
                errorWidget: (context, url, error) => const Icon(Icons.error),
              )
            : Image(
                fit: fit,
                image: AssetImage(assestImage ?? AppImages.user),
                color: overlayColor,
                height: height,
              ),
      ),
    );
  }
}
