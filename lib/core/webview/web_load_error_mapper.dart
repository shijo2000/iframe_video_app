/// Maps low-level WebView error strings to user-facing copy.
abstract final class WebLoadErrorMapper {
  const WebLoadErrorMapper._();

  static String toUserMessage(String description) {
    if (description.contains('ERR_NAME_NOT_RESOLVED')) {
      return 'Could not reach video host (DNS failed). '
          'Check the device or emulator has internet (AVD: Extended controls → Cellular / Wi‑Fi).';
    }
    if (description.contains('ERR_INTERNET_DISCONNECTED') ||
        description.contains('ERR_NETWORK_CHANGED')) {
      return 'No internet connection. Connect the device or emulator and tap Retry.';
    }
    return description;
  }
}
