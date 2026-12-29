import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:umbraway/main.dart';
import 'package:umbraway/state/umbra_controller.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  testWidgets('UmbraWay navigates Shade Map, Comfort modes, Settings, and all 6 locales', (
    tester,
  ) async {
    final controller = UmbraController();
    await controller.initialize();

    await tester.pumpWidget(
      UmbraWayApp(
        controller: controller,
        enableNetworkTiles: false,
      ),
    );
    await tester.pumpAndSettle();

    // Shade Map visible with default city
    expect(find.text('Madrid'), findsOneWidget);
    expect(find.text('Fountains'), findsOneWidget);

    // Switch to Comfort tab
    await tester.tap(find.text('Comfort'));
    await tester.pumpAndSettle();
    expect(find.text('Asphalt & Paw Safety'), findsOneWidget);

    // Switch activity mode to Run
    await tester.tap(find.text('Run'));
    await tester.pumpAndSettle();
    expect(find.text('UV INDEX'), findsOneWidget);

    // Switch to Settings tab
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('100% Free & Open Data'), findsOneWidget);
    expect(find.text('中文'), findsOneWidget);
    expect(find.text('हिन्दी'), findsOneWidget);

    // Cycle through all 8 supported locales cleanly
    for (final code in <String>['es', 'fr', 'de', 'it', 'pt', 'zh', 'hi', 'en']) {
      await controller.updateSettings(controller.settings.copyWith(localeCode: code));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    expect(find.text('100% Free & Open Data'), findsOneWidget);
  });
}
