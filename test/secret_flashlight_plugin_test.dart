import 'package:flutter_test/flutter_test.dart';
import 'package:secret_flashlight_plugin/secret_flashlight_plugin.dart';
import 'package:secret_flashlight_plugin/secret_flashlight_plugin_platform_interface.dart';
import 'package:secret_flashlight_plugin/secret_flashlight_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSecretFlashlightPluginPlatform
    with MockPlatformInterfaceMixin
    implements SecretFlashlightPluginPlatform {
  @override
  Future<void> offLight() async {}

  @override
  Future<void> onLight() async {}

  @override
  Future<void> toggleLight() async {}
}

void main() {
  final SecretFlashlightPluginPlatform initialPlatform =
      SecretFlashlightPluginPlatform.instance;

  test('$MethodChannelSecretFlashlightPlugin is the default instance', () {
    expect(
      initialPlatform,
      isInstanceOf<MethodChannelSecretFlashlightPlugin>(),
    );
  });

  test('toggleLight delegates to platform implementation', () async {
    MockSecretFlashlightPluginPlatform fakePlatform =
        MockSecretFlashlightPluginPlatform();
    SecretFlashlightPluginPlatform.instance = fakePlatform;

    await SecretFlashlightPlugin.toggleLight();
  });
}
