import 'package:flutter/material.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

/// Hooks Android WebView HTML5 fullscreen into host-driven UI (no activity rotation).
///
/// System UI chrome is left to the caller so this helper stays reusable and testable.
abstract final class AndroidHtmlFullscreenSupport {
  const AndroidHtmlFullscreenSupport._();

  static Future<void> install(
    AndroidWebViewController platform, {
    required void Function(Widget surface, void Function() dismissNative) onShow,
    required void Function() onHide,
  }) async {
    await platform.setMediaPlaybackRequiresUserGesture(false);
    await platform.setCustomWidgetCallbacks(
      onShowCustomWidget: onShow,
      onHideCustomWidget: onHide,
    );
  }
}
