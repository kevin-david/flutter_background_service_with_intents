import 'package:flutter_background_service_platform_interface/flutter_background_service_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

void _onStart(ServiceInstance service) {}

void main() {
  test('Android services acquire a wake lock by default', () {
    final configuration = AndroidConfiguration(
      onStart: _onStart,
      isForegroundMode: false,
    );

    expect(configuration.acquireWakeLock, isTrue);
  });

  test('Android services can disable the lifetime wake lock', () {
    final configuration = AndroidConfiguration(
      onStart: _onStart,
      isForegroundMode: false,
      acquireWakeLock: false,
    );

    expect(configuration.acquireWakeLock, isFalse);
  });
}
