import 'iot_torch_plugin_platform_interface.dart';

/// Public API for the IoT torch plugin.
///
/// The app should interact with the flashlight only through these
/// static methods, without using [MethodChannel] directly.
class IotTorchPlugin {
  /// Toggle the flashlight.
  ///
  /// Returns `true` if the torch is now on, `false` if it is off or if the
  /// current platform does not support torch control.
  static Future<bool> toggleTorch() {
    return IotTorchPluginPlatform.instance.toggleTorch();
  }
}
