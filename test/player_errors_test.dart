import 'package:audiobooks/addons/backend.dart';
import 'package:audiobooks/player/audiobook_player.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:just_audio/just_audio.dart';

void main() {
  test('a link that cannot be opened says what to try', () {
    final text = AudiobookPlayer.describe(
      PlayerException(1, 'Failed to open <link>.', 0),
    );
    expect(text, contains('network'));
    expect(text, isNot(contains('<link>')));
  });

  test('other player errors keep their own words', () {
    expect(
      AudiobookPlayer.describe(PlayerException(1, 'Unsupported format', 0)),
      'Unsupported format',
    );
  });

  test('an error page passed on by an extension becomes one short line', () {
    final text = AudiobookPlayer.describe(
      AddonException(
        'HTTP 503 from example.org: <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 '
        'Transitional//EN"><html><head>',
      ),
    );
    expect(text, contains('(HTTP 503 from example.org)'));
    expect(text, isNot(contains('<')));
    expect(
      AudiobookPlayer.describe(AddonException('<html><body>Oops')),
      isNot(contains('()')),
    );
    expect(AudiobookPlayer.describe(AddonException('No key')), 'No key');
  });
}
