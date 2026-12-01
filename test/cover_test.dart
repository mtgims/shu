import 'dart:io';
import 'dart:ui' as ui;

import 'package:audiobooks/widgets/cover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../integration_test/temp_paths.dart';

/// A PNG file of [width]×[height] in [dir], as a file: URL.
Future<String> png(Directory dir, int width, int height) async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(
    Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    Paint()..color = const Color(0xFF3366CC),
  );
  final image = await recorder.endRecording().toImage(width, height);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File('${dir.path}/${width}x$height.png');
  await file.writeAsBytes(bytes!.buffer.asUint8List());
  return Uri.file(file.path).toString();
}

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('covers'));
  tearDown(() => dir.deleteSync(recursive: true));

  /// Shows the cover and gives it real time to read and decode the file: until the picture
  /// shows, up to [wait] (decoding takes longer while the other test files run alongside).
  Future<void> show(
    WidgetTester tester,
    String url, {
    Duration wait = const Duration(seconds: 5),
  }) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: BookCover(title: 'A Book', url: url, size: 120),
          ),
        ),
      );
      final end = DateTime.now().add(wait);
      while (DateTime.now().isBefore(end)) {
        await Future<void>.delayed(const Duration(milliseconds: 25));
        await tester.pump();
        if (find.byType(RawImage).evaluate().isNotEmpty) break;
      }
    });
    await tester.pump();
  }

  testWidgets('a square cover is drawn once', (tester) async {
    await show(tester, (await tester.runAsync(() => png(dir, 300, 300)))!);
    expect(find.byType(RawImage), findsOneWidget);
  });

  testWidgets('a book cover is shown whole over a filled copy', (tester) async {
    await show(tester, (await tester.runAsync(() => png(dir, 200, 300)))!);
    expect(find.byType(RawImage), findsNWidgets(2));
  });

  testWidgets('a cover that cannot be read gets the generated one', (
    tester,
  ) async {
    // Nothing is expected to show: a short wait, not the full one.
    await show(
      tester,
      Uri.file('${dir.path}/missing.png').toString(),
      wait: const Duration(seconds: 1),
    );
    expect(find.byType(RawImage), findsNothing);
    expect(find.text('A Book'), findsOneWidget);
  });

  testWidgets('a web page served instead of a cover is not kept', (
    tester,
  ) async {
    // Widget tests answer every request with 400 unless this is lifted.
    HttpOverrides.global = null;
    final root = useTempAppStorage();
    addTearDown(() => root.delete(recursive: true));
    var page = true;
    final image = await tester.runAsync(
      () async =>
          File(Uri.parse(await png(dir, 50, 50)).toFilePath()).readAsBytes(),
    );
    final server = (await tester.runAsync(
      () => HttpServer.bind(InternetAddress.loopbackIPv4, 0),
    ))!;
    addTearDown(() => server.close(force: true));
    server.listen((req) async {
      if (page) {
        req.response.headers.contentType = ContentType.html;
        req.response.write('<html>Sign in to the Wi-Fi</html>');
      } else {
        req.response.headers.contentType = ContentType('image', 'png');
        req.response.add(image!);
      }
      await req.response.close();
    });
    final url = 'http://127.0.0.1:${server.port}/cover.png';

    await show(tester, url);
    expect(find.byType(RawImage), findsNothing);
    final covers = Directory('${root.path}/cache/covers');
    expect(covers.listSync(), isEmpty);

    page = false;
    imageCache.clear();
    await tester.pumpWidget(const SizedBox());
    await show(tester, url);
    expect(find.byType(RawImage), findsOneWidget);
    // An image is kept. Its write isn't awaited by the app: deleting the folder meanwhile
    // failed now and then ("Directory not empty"). The write flushes to disk, which takes
    // seconds while the full test run fills the disk with build caches.
    final kept = await tester.runAsync(() async {
      final end = DateTime.now().add(const Duration(seconds: 30));
      while (DateTime.now().isBefore(end)) {
        final files = covers.listSync().map((f) => f.path);
        if (files.isNotEmpty && !files.any((p) => p.endsWith('.tmp'))) {
          return true;
        }
        await Future<void>.delayed(const Duration(milliseconds: 25));
      }
      return false;
    });
    expect(kept, isTrue, reason: 'in the cache: ${covers.listSync()}');
  });
}
