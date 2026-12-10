import 'dart:ui';

import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';

class BurstSortBlurredBackdrop extends StatelessWidget {
  const BurstSortBlurredBackdrop({super.key, required this.image});

  final ImageProvider image;

  static const double _blurSigma = 30;

  @override
  Widget build(BuildContext context) => ClipRect(
    child: Stack(
      fit: StackFit.expand,
      children: <Widget>[
        ImageFiltered(
          imageFilter: ImageFilter.blur(sigmaX: _blurSigma, sigmaY: _blurSigma, tileMode: TileMode.clamp),
          child: DsImage(image: image),
        ),
        ColoredBox(color: DsColors.text.withValues(alpha: 0.4)),
      ],
    ),
  );
}
