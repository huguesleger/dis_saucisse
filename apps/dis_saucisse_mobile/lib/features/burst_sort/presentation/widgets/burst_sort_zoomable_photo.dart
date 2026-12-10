import 'package:core_ui/core_ui.dart';
import 'package:flutter/material.dart';

class BurstSortZoomablePhoto extends StatefulWidget {
  const BurstSortZoomablePhoto({super.key, required this.image});

  final ImageProvider image;

  @override
  State<BurstSortZoomablePhoto> createState() => _BurstSortZoomablePhotoState();
}

class _BurstSortZoomablePhotoState extends State<BurstSortZoomablePhoto> with SingleTickerProviderStateMixin {
  static const double _maxScale = 3;
  static const double _doubleTapScale = 2;

  final TransformationController _transformation = TransformationController();
  late final AnimationController _animation;
  late Animation<Matrix4> _zoom;
  Offset _doubleTapPosition = Offset.zero;

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(vsync: this, duration: const Duration(milliseconds: 250))
      ..addListener(_applyZoomStep);
    _zoom = Matrix4Tween(begin: Matrix4.identity(), end: Matrix4.identity()).animate(_animation);
  }

  void _applyZoomStep() => _transformation.value = _zoom.value;

  Matrix4 _zoomedOn(Offset position) => Matrix4.identity()
    ..translateByDouble(-position.dx * (_doubleTapScale - 1), -position.dy * (_doubleTapScale - 1), 0, 1)
    ..scaleByDouble(_doubleTapScale, _doubleTapScale, 1, 1);

  void _toggleZoom() {
    final Matrix4 target = _transformation.value.getMaxScaleOnAxis() > 1
        ? Matrix4.identity()
        : _zoomedOn(_doubleTapPosition);
    _zoom = Matrix4Tween(
      begin: _transformation.value,
      end: target,
    ).animate(CurvedAnimation(parent: _animation, curve: Curves.easeOutCubic));
    _animation.forward(from: 0);
  }

  @override
  void dispose() {
    _animation.dispose();
    _transformation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onDoubleTapDown: (TapDownDetails details) => _doubleTapPosition = details.localPosition,
    onDoubleTap: _toggleZoom,
    child: InteractiveViewer(
      transformationController: _transformation,
      maxScale: _maxScale,
      onInteractionStart: (_) => _animation.stop(),
      child: DsImage(image: widget.image, fit: BoxFit.contain),
    ),
  );
}
