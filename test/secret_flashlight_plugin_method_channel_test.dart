import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:secret_flashlight_plugin/secret_flashlight_plugin_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  MethodChannelSecretFlashlightPlugin platform =
      MethodChannelSecretFlashlightPlugin();
  const MethodChannel channel = MethodChannel('secret_flashlight_plugin');
  MethodCall? calledMethod;

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          calledMethod = methodCall;
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    calledMethod = null;
  });

  test('toggleLight invokes toggleLight method on channel', () async {
    await platform.toggleLight();
    expect(calledMethod?.method, 'toggleLight');
  });
}
