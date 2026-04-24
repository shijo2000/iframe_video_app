import 'package:iframe_video_app/features/video_feed/domain/video_item.dart';

/// Source of truth for which embeds appear in the feed.
///
/// Swap implementations (API, cache, CMS) without changing the UI layer.
abstract interface class VideoRepository {
  /// Immutable catalog in display order.
  List<VideoItem> get catalog;
}

/// Default Bunny Stream embeds bundled with the app.
final class BundledVideoRepository implements VideoRepository {
  const BundledVideoRepository();

  @override
  List<VideoItem> get catalog => _kBundled;

  static const List<VideoItem> _kBundled = [
    VideoItem(
      title: 'Video 1',
      subtitle: '',
      embedUrl:
          'https://iframe.mediadelivery.net/embed/427063/ae05efcc-d6c2-4ba3-8c7f-62eea0b8d82b',
    ),
    VideoItem(
      title: 'Video 2',
      subtitle: '',
      embedUrl:
          'https://iframe.mediadelivery.net/embed/427063/3a6106d7-c4a4-4f3d-a446-e61c27869990',
    ),
    VideoItem(
      title: 'Video 3',
      subtitle: '',
      embedUrl:
          'https://iframe.mediadelivery.net/embed/427063/77c8e234-8f5f-4875-8fd3-787cb7dcc4e0',
    ),
  ];
}
