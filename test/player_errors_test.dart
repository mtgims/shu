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
}
