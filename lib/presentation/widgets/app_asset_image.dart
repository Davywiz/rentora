import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppAssetImage extends StatelessWidget {
  const AppAssetImage({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.placeholderPadding,
  });

  final String assetPath;
  final BoxFit fit;
  final Alignment alignment;
  final EdgeInsetsGeometry? placeholderPadding;

  bool get _isSvg => assetPath.toLowerCase().endsWith('.svg');

  @override
  Widget build(BuildContext context) {
    if (_isSvg) {
      return Padding(
        padding: placeholderPadding ?? const EdgeInsets.all(20),
        child: SvgPicture.asset(
          assetPath,
          fit: BoxFit.contain,
          alignment: alignment,
        ),
      );
    }

    return Image.asset(
      assetPath,
      fit: fit,
      alignment: alignment,
      errorBuilder: (context, error, stackTrace) {
        return const ColoredBox(color: Color(0xFFEAF3FF));
      },
    );
  }
}
