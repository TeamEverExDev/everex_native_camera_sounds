import 'package:flutter_test/flutter_test.dart';
import 'package:everex_native_camera_sounds/everex_native_camera_sounds.dart';
import 'package:everex_native_camera_sounds/everex_native_camera_sounds_platform_interface.dart';
import 'package:everex_native_camera_sounds/everex_native_camera_sounds_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockEverexNativeCameraSoundsPlatform
    with MockPlatformInterfaceMixin
    implements EverexNativeCameraSoundsPlatform {
  bool playCalled = false;
  bool startRecordCalled = false;
  bool endRecordCalled = false;

  @override
  Future<void> play() async {
    playCalled = true;
  }

  @override
  Future<void> startRecord() async {
    startRecordCalled = true;
  }

  @override
  Future<void> endRecord() async {
    endRecordCalled = true;
  }
}

void main() {
  final EverexNativeCameraSoundsPlatform initialPlatform = EverexNativeCameraSoundsPlatform.instance;

  test('$MethodChannelEverexNativeCameraSounds is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelEverexNativeCameraSounds>());
  });

  test('play routes through platform interface', () async {
    final fakePlatform = MockEverexNativeCameraSoundsPlatform();
    EverexNativeCameraSoundsPlatform.instance = fakePlatform;

    await EverexNativeCameraSounds.play();

    expect(fakePlatform.playCalled, isTrue);
  });
}
