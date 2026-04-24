import 'package:flutter/foundation.dart';

/// Single playable entry in the catalog (embed URL + presentation strings).
@immutable
class VideoItem {
  const VideoItem({
    required this.title,
    required this.subtitle,
    required this.embedUrl,
  });

  final String title;
  final String subtitle;
  final String embedUrl;
}
