import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'web_load_error_mapper.dart';
import 'webview_platform_params.dart';

/// Builds a [WebViewController] preconfigured for HTTPS iframe embeds.
///
/// Keeps navigation policy and error mapping out of feature controllers.
final class EmbedWebViewControllerBuilder {
  EmbedWebViewControllerBuilder({
    required this.onClearLoadError,
    required this.onMainFrameLoadError,
  });

  final VoidCallback onClearLoadError;
  final void Function(String userVisibleMessage) onMainFrameLoadError;

  WebViewController build() {
    return WebViewController.fromPlatformCreationParams(
      WebviewPlatformParams.embedDefaults(),
    )
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => onClearLoadError(),
          onPageFinished: (_) => onClearLoadError(),
          onWebResourceError: (WebResourceError error) {
            debugPrint('WebView error: ${error.description}');
            final mainFrame = error.isForMainFrame ?? true;
            if (!mainFrame) {
              return;
            }
            onMainFrameLoadError(WebLoadErrorMapper.toUserMessage(error.description));
          },
        ),
      );
  }
}
