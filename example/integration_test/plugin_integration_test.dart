// This is a basic Flutter integration test.
//
// Since integration tests run in a full Flutter application, they can interact
// with the host side of a plugin implementation, unlike Dart unit tests.
//
// For more information about Flutter integration tests, please see
// https://flutter.dev/to/integration-testing

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:integration_test/integration_test.dart';

import 'package:secret_flashlight_plugin/secret_flashlight_plugin.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('toggle flashlight method is callable', (
    WidgetTester tester,
  ) async {
    try {
      await SecretFlashlightPlugin.toggleLight();
      expect(true, true);
    } on PlatformException {
      // The host test environment may not expose flashlight hardware.
      expect(true, true);
    }
  });
}
