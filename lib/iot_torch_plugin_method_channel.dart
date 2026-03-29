import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'iot_torch_plugin_platform_interface.dart';

/// An implementation of [IotTorchPluginPlatform] that uses method channels.
class MethodChannelIotTorchPlugin extends IotTorchPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final MethodChannel methodChannel = const MethodChannel('iot_torch_plugin');

  @override
  Future<bool> toggleTorch() async {
    try {
      final result = await methodChannel.invokeMethod<bool>('toggleTorch');
      return result ?? false;
    } on MissingPluginException {
      // No native implementation registered (e.g. iOS/web/desktop).
      // Return false so the app can show a "not supported" warning.
      return false;
    } on PlatformException {
      // Native side reported an error; also treat as "off".
      return false;
    }
  }
}
