import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fixed_responsive/fixed_responsive.dart';

void main() {
  testWidgets('FixedResponsive calculates based on shortest side',
      (WidgetTester tester) async {
    // -------------------------------------------------------------------------
    // 1. Simulate a standard Portrait Phone (390 x 844)
    // -------------------------------------------------------------------------
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;

    // Pump a widget so the Test Engine updates its internal dimensions
    await tester.pumpWidget(const SizedBox());

    // The shortest side is exactly 390. Multiplier is 1.0.
    expect(10.fw, 10.0);
    expect(24.fsp, 24.0);

    // -------------------------------------------------------------------------
    // 2. Simulate ROTATING to Landscape (844 x 390)
    // -------------------------------------------------------------------------
    tester.view.physicalSize = const Size(844, 390);
    tester.view.devicePixelRatio = 1.0;
    await tester.pumpWidget(const SizedBox());

    // The shortest side is STILL 390. The layout does NOT explode!
    expect(10.fw, 10.0);
    expect(24.fsp, 24.0);

    // -------------------------------------------------------------------------
    // 3. Simulate an iPad / Tablet (780 x 1024)
    // -------------------------------------------------------------------------
    tester.view.physicalSize = const Size(780, 1024);
    tester.view.devicePixelRatio = 1.0;
    await tester.pumpWidget(const SizedBox());

    // The shortest side is 780. (780 / 390 = 2.0).
    // Everything should gracefully double in size!
    expect(10.fw, 20.0);
    expect(24.fsp, 48.0);

    // Clean up memory after test
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
