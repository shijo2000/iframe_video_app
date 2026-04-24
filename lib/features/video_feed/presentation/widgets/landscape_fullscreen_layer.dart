import 'package:flutter/material.dart';

/// Portrait-safe fullscreen: parent stays portrait; content is shown in a 90° layout.
final class LandscapeFullscreenLayer extends StatelessWidget {
  const LandscapeFullscreenLayer({
    super.key,
    required this.bodyHeight,
    required this.screenWidth,
    required this.webView,
    required this.androidHtmlFullscreenChild,
  });

  final double bodyHeight;
  final double screenWidth;
  final Widget webView;
  final Widget? androidHtmlFullscreenChild;

  @override
  Widget build(BuildContext context) {
    final rotated = Center(
      child: RotatedBox(
        quarterTurns: 1,
        child: SizedBox(
          width: bodyHeight,
          height: screenWidth,
          child: androidHtmlFullscreenChild ?? webView,
        ),
      ),
    );

    if (androidHtmlFullscreenChild == null) {
      return rotated;
    }

    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.hardEdge,
      children: [
        Positioned.fill(child: webView),
        Positioned.fill(child: rotated),
      ],
    );
  }
}
