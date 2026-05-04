import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'secret_flashlight_plugin_method_channel.dart';

abstract class SecretFlashlightPluginPlatform extends PlatformInterface {
  /// Constructs a SecretFlashlightPluginPlatform.
  SecretFlashlightPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static SecretFlashlightPluginPlatform _instance =
      MethodChannelSecretFlashlightPlugin();

  /// The default instance of [SecretFlashlightPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelSecretFlashlightPlugin].
  static SecretFlashlightPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SecretFlashlightPluginPlatform] when
  /// they register themselves.
  static set instance(SecretFlashlightPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<void> onLight() {
    throw UnimplementedError('onLight() has not been implemented.');
  }

  Future<void> offLight() {
    throw UnimplementedError('offLight() has not been implemented.');
  }

  Future<void> toggleLight() {
    throw UnimplementedError('toggleLight() has not been implemented.');
  }
}
