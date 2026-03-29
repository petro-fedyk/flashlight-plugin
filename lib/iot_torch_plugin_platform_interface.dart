import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'iot_torch_plugin_method_channel.dart';

/// Platform interface for the torch plugin.
///
/// Exposes a single operation [toggleTorch] that should switch the
/// flashlight state and return the new state (`true` when on).
abstract class IotTorchPluginPlatform extends PlatformInterface {
  /// Constructs a [IotTorchPluginPlatform].
  IotTorchPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static IotTorchPluginPlatform _instance = MethodChannelIotTorchPlugin();

  /// The default instance of [IotTorchPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelIotTorchPlugin].
  static IotTorchPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [IotTorchPluginPlatform] when
  /// they register themselves.
  static set instance(IotTorchPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Toggle the torch and return the new state.
  ///
  /// Implementations should return `true` when the torch is on and `false`
  /// when it is off. If the platform does not support a torch, they should
  /// either return `false` or throw an [UnsupportedError].
  Future<bool> toggleTorch() {
    throw UnimplementedError('toggleTorch() has not been implemented.');
  }
}
