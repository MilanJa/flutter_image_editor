// Verification harness for the Built-in Kotlin migration — exercises the Android
// Kotlin implementation of image_editor_common end to end on a real device.
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_editor/image_editor.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<Uint8List> source() async =>
      (await rootBundle.load('assets/src.png')).buffer.asUint8List();

  test('flip runs through the Android Kotlin path', () async {
    final input = await source();
    expect(input.length, greaterThan(100));

    final option = ImageEditorOption()..addOption(const FlipOption(horizontal: true));
    final result = await ImageEditor.editImage(image: input, imageEditorOption: option);

    expect(result, isNotNull, reason: 'null result means the native handler failed');
    expect(result!.length, greaterThan(100));
    expect(result, isNot(equals(input)), reason: 'flip should change the bytes');
  });

  test('rotate + clip + colour matrix run through the Android Kotlin path', () async {
    final input = await source();

    final option = ImageEditorOption()
      ..addOption(const RotateOption(90))
      ..addOption(const ClipOption(x: 0, y: 0, width: 20, height: 20))
      ..addOption(ColorOption.saturation(0.5));

    final result = await ImageEditor.editImage(image: input, imageEditorOption: option);

    expect(result, isNotNull);
    expect(result!.length, greaterThan(100));
    // JPEG magic number (the default output format) — proves the native
    // encoder produced a real image rather than passing bytes through.
    expect(result.sublist(0, 3), equals([0xFF, 0xD8, 0xFF]));
  });
}
