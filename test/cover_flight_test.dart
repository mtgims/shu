import 'package:audiobooks/screens/now_playing_screen.dart' show coverInFlight;
import 'package:audiobooks/widgets/cover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('the flying cover starts as the bar\'s copy and turns sharp', (
    tester,
  ) async {
    final navigator = GlobalKey<NavigatorState>();
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        home: const Scaffold(
          body: Align(
            alignment: Alignment.bottomLeft,
            child: Hero(
              tag: 'cover',
              child: BookCover(title: 'Book', size: 56),
            ),
          ),
        ),
      ),
    );
    navigator.currentState!.push(
      MaterialPageRoute<void>(
        builder: (_) => const Scaffold(
          body: Center(
            child: Hero(
              tag: 'cover',
              flightShuttleBuilder: coverInFlight,
              child: SizedBox.square(
                dimension: 400,
                child: BookCover(title: 'Book'),
              ),
            ),
          ),
        ),
      ),
    );
    // Decode widths of the cover in flight, the only one with a fixed width.
    Iterable<int?> flying() => tester
        .widgetList<BookCover>(find.byType(BookCover))
        .map((c) => c.decodeWidth)
        .where((w) => w != null);

    await tester.pump(); // the new page is laid out
    await tester.pump(); // the flight starts
    final ratio = tester.view.devicePixelRatio;
    expect(flying(), [BookCover.decodeWidthFor(56 * ratio)]);
    await tester.pump(const Duration(milliseconds: 16));
    expect(flying(), [BookCover.decodeWidthFor(400 * ratio)]);
    await tester.pumpAndSettle();
    expect(flying(), isEmpty);
  });
}
