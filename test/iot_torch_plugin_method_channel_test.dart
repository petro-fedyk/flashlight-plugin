import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iot_torch_plugin/iot_torch_plugin_method_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final platform = MethodChannelIotTorchPlugin();
  const channel = MethodChannel('iot_torch_plugin');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
          // Simulate native implementation always turning the torch on.
          if (methodCall.method == 'toggleTorch') {
            return true;
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('toggleTorch via method channel', () async {
    final isOn = await platform.toggleTorch();
    expect(isOn, isTrue);
  });
}
