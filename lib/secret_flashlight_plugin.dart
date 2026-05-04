import 'secret_flashlight_plugin_platform_interface.dart';

class SecretFlashlightPlugin {
  static Future<void> onLight() {
    return SecretFlashlightPluginPlatform.instance.onLight();
  }

  static Future<void> offLight() {
    return SecretFlashlightPluginPlatform.instance.offLight();
  }

  static Future<void> toggleLight() {
    return SecretFlashlightPluginPlatform.instance.toggleLight();
  }
}

/// Backwards-compatible wrapper matching requested API name.
class MyNewPlugin {
  static Future<void> onLight() => SecretFlashlightPlugin.onLight();
  static Future<void> offLight() => SecretFlashlightPlugin.offLight();
  static Future<void> toggleLight() => SecretFlashlightPlugin.toggleLight();
}
