import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'secret_flashlight_plugin_platform_interface.dart';

/// An implementation of [SecretFlashlightPluginPlatform] that uses method channels.
class MethodChannelSecretFlashlightPlugin
    extends SecretFlashlightPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('secret_flashlight_plugin');

  @override
  Future<void> onLight() async {
    await methodChannel.invokeMethod<void>('onLight');
  }

  @override
  Future<void> offLight() async {
    await methodChannel.invokeMethod<void>('offLight');
  }

  @override
  Future<void> toggleLight() async {
    await methodChannel.invokeMethod<void>('toggleLight');
  }
}
