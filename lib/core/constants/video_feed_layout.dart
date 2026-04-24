/// Layout ratios for the feed + inline player split.
abstract final class VideoFeedLayout {
  const VideoFeedLayout._();

  static const int playerFlex = 5;
  static const int listFlex = 9;

  static int get totalFlex => playerFlex + listFlex;

  /// Height of the inline player strip for a given body height.
  static double playerHeight(double bodyHeight) =>
      bodyHeight * playerFlex / totalFlex;
}
