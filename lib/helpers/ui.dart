import 'dart:io';
import 'package:flutter/services.dart';

class UIHelper {
  /// Toggle fullscreen mode (mobile only)
  static Future<void> handleToggleFullscreen({
    VoidCallback? beforeCallback,
    VoidCallback? afterCallback,
    required bool isFullscreen,
  }) async {
    if (beforeCallback != null) beforeCallback();

    if (isFullscreen) {
      await enableImmersiveMode();
    } else {
      await exitImmersiveMode();
    }

    if (afterCallback != null) afterCallback();
  }

  /// Reset orientation to allow all (alias for enableAutoRotate)
  static Future<void> resetOrientation() => enableAutoRotate();

  /// Force landscape orientation (mobile only)
  static Future<void> forceLandscape() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    }
  }

  /// Force portrait orientation (mobile only)
  static Future<void> forcePortrait() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
  }

  /// Enable immersive mode (hide all system UI)
  static Future<void> enableImmersiveMode() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  /// Exit immersive mode (show system UI)
  static Future<void> exitImmersiveMode() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  /// Hide only status bar (mobile only)
  static Future<void> hideStatusBarOnly() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom],
      );
    }
  }

  /// Hide only navigation bar (mobile only)
  static Future<void> hideNavigationBarOnly() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: [SystemUiOverlay.top],
      );
    }
  }

  /// Show all system overlays (mobile only)
  static Future<void> showAllOverlays() async {
    if (Platform.isAndroid || Platform.isIOS) {
      await SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: SystemUiOverlay.values,
      );
    }
  }
}