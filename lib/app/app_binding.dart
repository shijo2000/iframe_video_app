import 'package:get/get.dart';
import 'package:iframe_video_app/features/video_feed/data/video_repository.dart';
import 'package:iframe_video_app/features/video_feed/presentation/controllers/video_feed_controller.dart';

/// Application-wide service registration (GetX).
final class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<VideoRepository>(const BundledVideoRepository(), permanent: true);
    Get.put(
      VideoFeedController(repository: Get.find<VideoRepository>()),
      permanent: false,
    );
  }
}
