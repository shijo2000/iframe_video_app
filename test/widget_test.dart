import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:iframe_video_app/app/app_widget.dart';
import 'package:iframe_video_app/features/video_feed/presentation/controllers/video_feed_controller.dart';

void main() {
  testWidgets('Video feed shows app bar title', (WidgetTester tester) async {
    await tester.pumpWidget(const IframeVideoApp());
    await tester.pump();
    expect(Get.isRegistered<VideoFeedController>(), isTrue);
    expect(find.text('Videos'), findsOneWidget);
  });
}
