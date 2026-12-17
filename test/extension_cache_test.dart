import 'dart:io';

import 'package:audiobooks/extensions/host.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'entries kept a day or longer survive a restart, others do not',
    () async {
      final dir = await Directory.systemTemp.createTemp('shu_cache');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/cache.json');

      final before = ExtensionHost(keepIn: file);
      await before.run('cacheSet', [
        'x:loaded',
        {'hash': 'abc'},
        30 * 24 * 3600,
      ]);
      await before.run('cacheSet', ['x:search', 'short', 600]);
      await Future<void>.delayed(
        const Duration(seconds: 3),
      ); // the save waits 2 s

      final after = ExtensionHost(keepIn: file);
      expect(await after.run('cacheGet', ['x:loaded']), {'hash': 'abc'});
      expect(await after.run('cacheGet', ['x:search']), isNull);

      // Without a file nothing is written, as in tests and extension isolates.
      final memoryOnly = ExtensionHost();
      await memoryOnly.run('cacheSet', ['y', 1, 30 * 24 * 3600]);
      expect(await memoryOnly.run('cacheGet', ['y']), 1);
    },
  );

  test('an unreadable file starts an empty cache', () async {
    final dir = await Directory.systemTemp.createTemp('shu_cache');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/cache.json')..writeAsStringSync('{not json');
    final host = ExtensionHost(keepIn: file);
    expect(await host.run('cacheGet', ['x']), isNull);
  });
}
