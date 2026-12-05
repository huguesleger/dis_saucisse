import 'package:core_ui/core_ui.dart';
import 'package:dis_saucisse_mobile/features/photo_library/data/data_sources/photo_thumbnail_image.dart';
import 'package:dis_saucisse_mobile/features/photo_library/domain/entities/photo_id.dart';
import 'package:flutter/material.dart';

class BurstSortPhoto extends StatelessWidget {
  const BurstSortPhoto({super.key, required this.photoId});

  final PhotoId photoId;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: DsColors.pageBackground,
    child: AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: DsImage(key: ValueKey<PhotoId>(photoId), image: PhotoThumbnailImage(photoId, size: 1600)),
    ),
  );
}
