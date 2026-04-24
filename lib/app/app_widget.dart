import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iframe_video_app/app/app_binding.dart';
import 'package:iframe_video_app/app/theme/app_theme.dart';
import 'package:iframe_video_app/features/video_feed/presentation/pages/video_feed_page.dart';

class IframeVideoApp extends StatelessWidget {
  const IframeVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Video feed',
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      theme: AppTheme.light(),
      home: const VideoFeedPage(),
    );
  }
}
