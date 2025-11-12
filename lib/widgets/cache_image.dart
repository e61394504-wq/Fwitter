// import 'package:cached_network_image/cached_network_image.dart'; // Disabled for build
import 'package:flutter/material.dart';
import 'package:pix/helper/constant.dart';

class CacheImage extends StatelessWidget {
  const CacheImage({
    Key? key,
    this.path,
    this.fit = BoxFit.contain,
    this.errorWidget,
  }) : super(key: key);
  final String? path;
  final BoxFit fit;
  final Widget? errorWidget;

  Widget customNetworkImage(String? path, {BoxFit fit = BoxFit.contain}) {
    // Temporarily using Image.network instead of CachedNetworkImage for build
    return Image.network(
      path ?? Constants.dummyProfilePic,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: const Color(0xffeeeeee),
        );
      },
      errorBuilder: (context, error, stackTrace) =>
          errorWidget ??
          Container(
            color: const Color(0xffeeeeee),
            child: Icon(
              Icons.error,
              color: Colors.grey[700],
            ),
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return customNetworkImage(path, fit: fit);
  }
}
