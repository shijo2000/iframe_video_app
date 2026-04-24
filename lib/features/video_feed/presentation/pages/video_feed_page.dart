import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iframe_video_app/core/constants/video_feed_layout.dart';
import 'package:iframe_video_app/features/video_feed/presentation/controllers/video_feed_controller.dart';
import 'package:iframe_video_app/features/video_feed/presentation/widgets/landscape_fullscreen_layer.dart';
import 'package:iframe_video_app/features/video_feed/presentation/widgets/video_catalog_list.dart';
import 'package:iframe_video_app/features/video_feed/presentation/widgets/web_load_error_overlay.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Feed layout: inline embed player + selectable catalog.
///
/// [WebViewWidget] is built once per [LayoutBuilder] pass (not inside [Obx]) so
/// Android does not stack duplicate platform views on reactive rebuilds.
final class VideoFeedPage extends GetView<VideoFeedController> {
  const VideoFeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Videos'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bodyHeight = constraints.maxHeight;
          final playerHeight = VideoFeedLayout.playerHeight(bodyHeight);
          final screenWidth = MediaQuery.sizeOf(context).width;

          final c = controller;
          final webView = WebViewWidget(
            key: c.webViewWidgetKey,
            controller: c.webViewController,
          );

          return Obx(() {
            final fullscreen = c.isFullscreen.value;
            final loadError = c.webLoadError.value;
            final androidFs = c.androidHtmlFullscreenChild.value;

            return Stack(
              fit: StackFit.expand,
              clipBehavior: Clip.none,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: playerHeight,
                      child: const ColoredBox(color: Colors.black),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: VideoCatalogList(
                        videos: c.videos,
                        currentIndex: c.currentIndex.value,
                        onVideoSelected: c.selectVideo,
                      ),
                    ),
                  ],
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: fullscreen ? bodyHeight : playerHeight,
                  child: Material(
                    color: Colors.black,
                    child: fullscreen
                        ? LandscapeFullscreenLayer(
                            bodyHeight: bodyHeight,
                            screenWidth: screenWidth,
                            webView: webView,
                            androidHtmlFullscreenChild: androidFs,
                          )
                        : Stack(
                            fit: StackFit.expand,
                            clipBehavior: Clip.hardEdge,
                            children: [
                              Positioned.fill(child: webView),
                              if (loadError != null)
                                Positioned.fill(
                                  child: WebLoadErrorOverlay(
                                    message: loadError,
                                    onRetry: c.retryLoad,
                                  ),
                                ),
                            ],
                          ),
                  ),
                ),
                if (fullscreen)
                  SafeArea(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Material(
                          color: Colors.black38,
                          shape: const CircleBorder(),
                          child: IconButton(
                            icon: const Icon(Icons.close, color: Colors.white, size: 24),
                            onPressed: c.exitFullscreen,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          });
        },
      ),
    );
  }
}
