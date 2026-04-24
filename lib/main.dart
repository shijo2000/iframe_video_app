import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iframe_video_app/app/app_widget.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const IframeVideoApp());
}
