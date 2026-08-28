import 'package:flutter/services.dart';
import 'package:flutter_background_service_android/flutter_background_service_android.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('on starts listening for service events before configure', () async {
    const eventChannel = MethodChannel(
      'id.flutter/background_service/android/event',
      JSONMethodCodec(),
    );
    final calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(eventChannel, (call) async {
      calls.add(call);
      return null;
    });

    final subscription = FlutterBackgroundServiceAndroid()
        .on('scheduledSyncComplete')
        .listen((_) {});
    await Future<void>.delayed(Duration.zero);

    expect(calls.map((call) => call.method), contains('listen'));

    await subscription.cancel();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(eventChannel, null);
  });
}
