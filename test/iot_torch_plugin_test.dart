import 'package:flutter_test/flutter_test.dart';
import 'package:iot_torch_plugin/iot_torch_plugin.dart';
import 'package:iot_torch_plugin/iot_torch_plugin_platform_interface.dart';
import 'package:iot_torch_plugin/iot_torch_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockIotTorchPluginPlatform
    with MockPlatformInterfaceMixin
    implements IotTorchPluginPlatform {
  @override
  Future<bool> toggleTorch() => Future<bool>.value(true);
}

void main() {
  final IotTorchPluginPlatform initialPlatform =
      IotTorchPluginPlatform.instance;

  test('$MethodChannelIotTorchPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelIotTorchPlugin>());
  });

  test('toggleTorch delegates to platform implementation', () async {
    final fakePlatform = MockIotTorchPluginPlatform();
    IotTorchPluginPlatform.instance = fakePlatform;

    final isOn = await IotTorchPlugin.toggleTorch();
    expect(isOn, isTrue);
  });
}
