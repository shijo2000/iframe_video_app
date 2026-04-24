import 'package:flutter/material.dart';
import 'package:iframe_video_app/features/video_feed/domain/video_item.dart';
import 'package:iframe_video_app/features/video_feed/presentation/widgets/video_catalog_tile.dart';

/// Scrollable catalog driven by immutable [VideoItem] rows.
final class VideoCatalogList extends StatelessWidget {
  const VideoCatalogList({
    super.key,
    required this.videos,
    required this.currentIndex,
    required this.onVideoSelected,
    this.horizontalPadding = 12,
    this.verticalPadding = 10,
    this.itemSpacing = 8,
  });

  final List<VideoItem> videos;
  final int currentIndex;
  final ValueChanged<int> onVideoSelected;
  final double horizontalPadding;
  final double verticalPadding;
  final double itemSpacing;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      itemCount: videos.length,
      separatorBuilder: (_, __) => SizedBox(height: itemSpacing),
      itemBuilder: (context, index) {
        final item = videos[index];
        return VideoCatalogTile(
          item: item,
          selected: index == currentIndex,
          onTap: () => onVideoSelected(index),
        );
      },
    );
  }
}
