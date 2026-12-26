import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/moments_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/media_store.dart';
import 'package:gymmane/services/photo_date.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/file_thumb.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _shot = base64Decode('/9j/4AAQSkZJRgABAQAAAQABAAD/4QB0RXhpZgAATU0AKgAAAAgAAwEPAAIAAAAEQ2FtAAEyAAIAAAAUAAAAModpAAQAAAABAAAARgAAAAAyMDI2OjA1OjAyIDEwOjAwOjAwAAABkAMAAgAAABQAAABYAAAAADIwMjQ6MDM6MDkgMTg6NDU6MTIA/9sAQwAbEhQXFBEbFxYXHhwbIChCKyglJShROj0wQmBVZWRfVV1baniZgWpxkHNbXYW1hpCeo6utq2eAvMm6pseZqKuk/9sAQwEcHh4oIyhOKytOpG5dbqSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSkpKSk/8AAEQgACAAIAwEiAAIRAQMRAf/EABUAAQEAAAAAAAAAAAAAAAAAAAAF/8QAFBABAAAAAAAAAAAAAAAAAAAAAP/EABQBAQAAAAAAAAAAAAAAAAAAAAP/xAAUEQEAAAAAAAAAAAAAAAAAAAAA/9oADAMBAAIRAxEAPwCaAEr/2Q==');

Uint8List _jpeg(Map<int, String> dates, Endian order) {
  final tiff = BytesBuilder();
  void u16(int v) => tiff.add((ByteData(2)..setUint16(0, v, order)).buffer.asUint8List());
  void u32(int v) => tiff.add((ByteData(4)..setUint32(0, v, order)).buffer.asUint8List());
  tiff.add(order == Endian.little ? [0x49, 0x49] : [0x4D, 0x4D]);
  u16(42);
  u32(8);
  u16(1);
  u16(0x8769);
  u16(4);
  u32(1);
  u32(26);
  u32(0);
  u16(dates.length);
  var at = 26 + 2 + dates.length * 12 + 4;
  for (final tag in dates.keys) {
    u16(tag);
    u16(2);
    u32(20);
    u32(at);
    at += 20;
  }
  u32(0);
  for (final d in dates.values) {
    tiff.add([...ascii.encode(d), 0]);
  }
  final exif = [...ascii.encode('Exif'), 0, 0, ...tiff.toBytes()];
  final size = exif.length + 2;
  return Uint8List.fromList([0xFF, 0xD8, 0xFF, 0xE0, 0, 4, 1, 2, 0xFF, 0xE1, size >> 8, size & 255, ...exif, 0xFF, 0xD9]);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    setAppLanguage('en');
  });

  testWidgets('fotos: con muchas fotos solo se construyen las que se ven', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    final now = DateTime.now();
    for (var i = 0; i < 120; i++) {
      fit.moments.add(Moment(now.subtract(Duration(days: i)), 'missing-$i.jpg'));
    }
    fit.goMoments();
    await tester.pumpWidget(const GymManeApp());
    await tester.pumpAndSettle();

    final built = find.byType(FileThumb).evaluate().length;
    expect(built, greaterThan(0));
    expect(built, lessThan(60));
    fit.moments.clear();
    fit.persistNow();
  });

  group('fecha de la foto', () {
    test('sale de los datos que guarda la cámara', () {
      expect(photoTakenAt(_shot), DateTime(2024, 3, 9, 18, 45, 12));
      for (final order in [Endian.little, Endian.big]) {
        expect(photoTakenAt(_jpeg({0x9003: '2023:12:31 23:59:58'}, order)), DateTime(2023, 12, 31, 23, 59, 58));
        expect(photoTakenAt(_jpeg({0x9004: '2022:01:02 03:04:05'}, order)), DateTime(2022, 1, 2, 3, 4, 5));
      }
    });

    test('sin fecha, con una imposible o con el fichero roto no se inventa nada', () {
      expect(photoTakenAt(Uint8List(0)), isNull);
      expect(photoTakenAt(Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 0, 0, 0, 0])), isNull);
      for (final bad in ['0000:00:00 00:00:00', '    :  :     :  :  ', '2024:13:40 10:00:00', '2099:01:01 10:00:00']) {
        expect(photoTakenAt(_jpeg({0x9003: bad}, Endian.big)), isNull, reason: bad);
      }
      for (var n = 0; n < _shot.length; n++) {
        photoTakenAt(Uint8List.sublistView(_shot, 0, n));
      }
      for (var n = 2; n < 220; n++) {
        for (final v in [0, 0x7F, 0xFF]) {
          photoTakenAt(Uint8List.fromList(_shot)..[n] = v);
        }
      }
    });

    testWidgets('las de la galería entran con su día y las de un entreno con el del entreno', (tester) async {
      await tester.runAsync(() async {
        final dir = Directory.systemTemp.createTempSync('moments');
        addTearDown(() {
          MediaStore.directory = null;
          dir.deleteSync(recursive: true);
        });
        MediaStore.directory = (Directory('${dir.path}/media')..createSync()).path;
        final old = File('${dir.path}/old.jpg')..writeAsBytesSync(_shot);
        final plain = File('${dir.path}/plain.jpg')..writeAsBytesSync(_jpeg({}, Endian.big));
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/image_picker'), (call) async => [old.path, plain.path]);

        final before = DateTime.now();
        await addMomentsFrom(ImageSource.gallery);
        expect(fit.moments, hasLength(2));
        expect(fit.moments.first.date, DateTime(2024, 3, 9, 18, 45, 12));
        expect(fit.moments.last.date.isBefore(before), isFalse);
        expect(fit.momentsNewest.last.date.year, 2024);

        fit.moments.clear();
        final session = DateTime(2025, 6, 1, 9);
        await addMomentsFrom(ImageSource.gallery, date: session);
        expect(fit.moments.map((m) => m.date), [session, session]);
        fit.moments.clear();
        fit.persistNow();
      });
    });
  });
}
