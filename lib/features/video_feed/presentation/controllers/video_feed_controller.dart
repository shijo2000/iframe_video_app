import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iframe_video_app/core/webview/android_html_fullscreen_support.dart';
import 'package:iframe_video_app/core/webview/embed_web_view_controller_builder.dart';
import 'package:iframe_video_app/features/video_feed/data/video_repository.dart';
import 'package:iframe_video_app/features/video_feed/domain/video_item.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

/// Orchestrates catalog selection, embed [WebViewController], and fullscreen chrome.
final class VideoFeedController extends GetxController {
  VideoFeedController({required VideoRepository repository})
      : _repository = repository;

  final VideoRepository _repository;

  late final List<VideoItem> _catalog =
      List<VideoItem>.unmodifiable(_repository.catalog);

  List<VideoItem> get videos => _catalog;

  final RxInt currentIndex = 0.obs;
  final RxBool isFullscreen = false.obs;
  final Rxn<Widget> androidHtmlFullscreenChild = Rxn<Widget>();
  final Rxn<String> webLoadError = Rxn<String>();

  final GlobalKey webViewWidgetKey = GlobalKey(debugLabel: 'embedWebView');

  late final WebViewController webViewController;

  void Function()? _androidHtmlFullscreenDismiss;

  VideoItem get currentVideo => _catalog[currentIndex.value];

  String get currentUrl => currentVideo.embedUrl;

  @override
  void onInit() {
    super.onInit();
    webViewController = EmbedWebViewControllerBuilder(
      onClearLoadError: () => webLoadError.value = null,
      onMainFrameLoadError: (message) => webLoadError.value = message,
    ).build();
    unawaited(_finishWebViewInit());
  }

  Future<void> _finishWebViewInit() async {
    final platform = webViewController.platform;
    if (platform is AndroidWebViewController) {
      await AndroidHtmlFullscreenSupport.install(
        platform,
        onShow: (Widget surface, void Function() dismissNative) {
          androidHtmlFullscreenChild.value = surface;
          _androidHtmlFullscreenDismiss = dismissNative;
          isFullscreen.value = true;
          SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
        },
        onHide: () {
          androidHtmlFullscreenChild.value = null;
          _androidHtmlFullscreenDismiss = null;
          isFullscreen.value = false;
          SystemChrome.setEnabledSystemUIMode(
            SystemUiMode.edgeToEdge,
            overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
          );
        },
      );
    }
    await webViewController.loadRequest(Uri.parse(currentUrl));
  }

  void retryLoad() {
    webLoadError.value = null;
    unawaited(webViewController.loadRequest(Uri.parse(currentUrl)));
  }

  void selectVideo(int index) {
    if (index < 0 || index >= _catalog.length) {
      return;
    }
    if (isFullscreen.value) {
      exitFullscreen();
    }
    currentIndex.value = index;
    unawaited(webViewController.loadRequest(Uri.parse(currentUrl)));
  }

  void exitFullscreen() {
    if (_androidHtmlFullscreenDismiss != null) {
      final dismiss = _androidHtmlFullscreenDismiss!;
      _androidHtmlFullscreenDismiss = null;
      dismiss();
      return;
    }
    isFullscreen.value = false;
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
  }

  @override
  void onClose() {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    super.onClose();
  }
}
