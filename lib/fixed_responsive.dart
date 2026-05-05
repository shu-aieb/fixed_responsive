import 'package:flutter/widgets.dart';
import 'dart:ui';

/// Professional Mobile-First Scaling Extension.
///
/// Calculates scaling based on the shortest side of the device screen.
/// This guarantees fonts and paddings scale up proportionally on large tablets,
/// but NEVER change size when rotating a mobile phone to landscape.
extension FixedResponsive on num {
  /// Base multiplier calculated against a standard 390dp mobile width (e.g., iPhone 14).
  double get fixedScale {
    // Safely get the physical dimensions of the current device screen
    final FlutterView view = PlatformDispatcher.instance.views.first;

    // shortestSide ignores orientation. It always returns the width in portrait mode,
    // or the height in landscape mode.
    final double shortestSide = MediaQueryData.fromView(view).size.shortestSide;

    // 390 is the base design width
    return this * (shortestSide / 390);
  }

  /// Use [.fsp] for Fonts and Icons.
  /// Keeps text highly readable across all devices without breaking on rotation.
  double get fsp => fixedScale;

  /// Use [.fw] for Padding, Margins, Widths, and Heights.
  /// Keeps layout constraints strict and predictable.
  double get fw => fixedScale;
}
