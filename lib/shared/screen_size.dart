import 'package:flutter/widgets.dart';

enum ScreenSize { small, medium, large }

extension ScreenSizeX on BuildContext {
  ScreenSize get screenSize {
    final width = MediaQuery.sizeOf(this).width;
    if (width < 400) return ScreenSize.small;
    if (width < 720) return ScreenSize.medium;
    return ScreenSize.large;
  }

  bool get isTablet => screenSize == ScreenSize.large;
  bool get isSmallPhone => screenSize == ScreenSize.small;
}
