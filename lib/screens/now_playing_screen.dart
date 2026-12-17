import 'dart:async';
import 'dart:io' show Platform;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import '../addons/addon_store.dart';
import '../addons/models.dart';
import '../app.dart';
import '../library/library_store.dart';
import '../player/audiobook_player.dart';
import '../theme.dart';
import '../widgets/adaptive.dart';
import '../widgets/book_tiles.dart';
import '../widgets/cover.dart';
import '../widgets/cover_colors.dart';
import '../widgets/download_button.dart';
import '../widgets/marked_track.dart';
import '../widgets/more_menu.dart';
import 'book_progress.dart';
import 'driving_screen.dart';
import 'marks.dart';
import 'player_cover.dart';
import 'player_extras.dart';
import 'player_sheet.dart';

export 'player_extras.dart' show PlayerExtras;

/// The full player: cover, chapter, seek bar, transport, speed, sleep timer and bookmarks, in
/// the colours of the book's cover.
class NowPlayingScreen extends StatelessWidget {
  const NowPlayingScreen({super.key, this.coverKey, this.coverAway});

  /// In a phone's player sheet: the cover's key, to find where it rests, and whether the sheet
  /// draws the cover itself (on its way between the mini player and here).
  final GlobalKey? coverKey;
  final ValueListenable<bool>? coverAway;

  static Route<void> route() => PlayerRoute();

  @override
  Widget build(BuildContext context) {
    final player = AppScope.of(context).player;
    // Rebuilt only for another book: chapters, bookmarks and the history are followed by the
    // parts that show them, not by the whole page and its colours.
    return _OnNewBook(
      current: player.current,
      builder: (context, entry) => CoverTheme(
        url: entry?.book.cover,
        child: Builder(builder: (context) => _page(context, player, entry)),
      ),
    );
  }

  Widget _page(
    BuildContext context,
    AudiobookPlayer player,
    LibraryEntry? entry,
  ) {
    final scheme = Theme.of(context).colorScheme;
    // Wide windows show the chapters beside the player instead of in a sheet.
    final sidePane = MediaQuery.sizeOf(context).width >= 1000;
    // A phone on its side: no bar across the top, its buttons sit beside the cover instead.
    final short = isShort(context) && entry != null;
    return Scaffold(
      backgroundColor: scheme.surface,
      appBar: short
          ? null
          : AppBar(
              backgroundColor: Colors.transparent,
              leading: _close(context),
              actions: _actions(context, player, entry, sidePane),
            ),
      extendBodyBehindAppBar: true,
      body: Stack(
        fit: StackFit.expand,
        children: [
          CoverBackdrop(url: entry?.book.cover),
          if (entry == null)
            const Center(child: Text('Nothing is playing.'))
          else if (short)
            _short(context, player, entry, sidePane)
          else
            _body(context, player, entry, sidePane),
        ],
      ),
    );
  }

  Widget _close(BuildContext context) => IconButton(
    tooltip: 'Close',
    // A sheet (phones, tablets) folds down; the page of a mouse-driven window closes.
    icon: Icon(
      isWide(context) && coverKey == null
          ? Icons.close
          : Icons.keyboard_arrow_down,
    ),
    onPressed: () => closePlayer(context),
  );

  List<Widget> _actions(
    BuildContext context,
    AudiobookPlayer player,
    LibraryEntry? entry,
    bool sidePane,
  ) => [
    if (entry != null && _phone)
      IconButton(
        tooltip: 'Driving mode',
        icon: const Icon(Icons.directions_car_outlined),
        onPressed: () => Navigator.of(context).push(DrivingScreen.route()),
      ),
    if (!sidePane && entry != null)
      IconButton(
        tooltip: 'Chapters and bookmarks',
        icon: const Icon(Icons.format_list_numbered),
        onPressed: () => _showMarks(context, player, entry),
      ),
    ListenableBuilder(
      listenable: AppScope.of(context).downloads,
      builder: (context, _) => MoreMenu(
        items: [
          MenuItemButton(
            leadingIcon: const Icon(Icons.tune),
            onPressed: () => showAudioSettings(context, player.settings),
            child: const Text('Playback settings'),
          ),
          if (entry != null && _phone)
            MenuItemButton(
              leadingIcon: const Icon(Icons.directions_car_outlined),
              onPressed: () =>
                  Navigator.of(context).push(DrivingScreen.route()),
              child: const Text('Driving mode'),
            ),
          if (entry != null)
            ?downloadItem(
              context,
              AppScope.of(context).addons.byId(entry.addonId),
              entry,
            ),
        ],
      ),
    ),
  ];

  /// A phone on its side, a few hundred pixels tall: the cover as tall as the screen on the
  /// left; on the right a row of buttons (the app bar's, then speed, sleep timer and bookmark
  /// in their small form), and under it the titles, one line each, the progress, the seek bar
  /// and the transport, at full size where they fit (shrunk a little where they don't, never
  /// scrolled: that would fight the drag that folds the sheet).
  Widget _short(
    BuildContext context,
    AudiobookPlayer player,
    LibraryEntry entry,
    bool sidePane,
  ) => SafeArea(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: LayoutBuilder(
        builder: (context, box) {
          final side = math
              .min(box.maxHeight, box.maxWidth * 0.42)
              .clamp(96.0, 380.0);
          return Row(
            children: [
              PlayerCover(
                player: player,
                entry: entry,
                size: side,
                heroTag: playerCoverTag,
                flightShuttleBuilder: coverInFlight,
                coverKey: coverKey,
                away: coverAway,
                overlay: _StatusBanner(player: player),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        _close(context),
                        const Spacer(),
                        PlayerExtras(player: player, compact: true),
                        ..._actions(context, player, entry, sidePane),
                      ],
                    ),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, room) => FittedBox(
                          fit: BoxFit.scaleDown,
                          child: SizedBox(
                            width: room.maxWidth,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListenableBuilder(
                                  listenable: player.current,
                                  builder: (_, _) =>
                                      _Titles(entry: entry, oneLine: true),
                                ),
                                _NextInSeries(player: player, entry: entry),
                                if (entry.book.chapters.length > 1) ...[
                                  const SizedBox(height: 12),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24,
                                    ),
                                    child: BookProgress(
                                      player: player,
                                      entry: entry,
                                    ),
                                  ),
                                ] else
                                  const SizedBox(height: 8),
                                RepaintBoundary(
                                  child: PlayerSeekBar(player: player),
                                ),
                                ListenableBuilder(
                                  listenable: player.current,
                                  builder: (_, _) => PlayerTransport(
                                    player: player,
                                    entry: entry,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    ),
  );

  Widget _body(
    BuildContext context,
    AudiobookPlayer player,
    LibraryEntry entry,
    bool sidePane,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final main = SafeArea(
      child: LayoutBuilder(
        builder: (context, box) {
          Widget cover(double size) => PlayerCover(
            player: player,
            entry: entry,
            size: size,
            heroTag: playerCoverTag,
            flightShuttleBuilder: coverInFlight,
            coverKey: coverKey,
            away: coverAway,
            // The status sits on the cover so it never pushes the controls down.
            overlay: _StatusBanner(player: player),
          );
          final controls = Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListenableBuilder(
                listenable: player.current,
                builder: (_, _) => _Titles(entry: entry),
              ),
              _NextInSeries(player: player, entry: entry),
              if (entry.book.chapters.length > 1) ...[
                const SizedBox(height: 16),
                Padding(
                  // In line with the seek bar's track and times.
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: BookProgress(player: player, entry: entry),
                ),
                const SizedBox(height: 8),
              ] else
                const SizedBox(height: 20),
              // Repaints often; keep it from repainting the cover and text.
              RepaintBoundary(child: PlayerSeekBar(player: player)),
              ListenableBuilder(
                listenable: player.current,
                builder: (_, _) =>
                    PlayerTransport(player: player, entry: entry),
              ),
              const SizedBox(height: 8),
              PlayerExtras(player: player),
            ],
          );
          // SafeArea already keeps clear of the app bar (the body extends behind it). Wide
          // windows have no gesture bar below: as much room below as the app bar above, so the
          // page sits in the middle of the window.
          final wide = isWide(context);
          final padding = EdgeInsets.fromLTRB(
            24,
            wide ? 0 : kToolbarHeight,
            24,
            wide ? kToolbarHeight : 8,
          );
          Widget column(List<Widget> children) => Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: children,
              ),
            ),
          );
          // Short and wide (a phone or small tablet on its side): the cover beside the controls,
          // so play is always on screen. The controls shrink to fit rather than scroll (a scroll
          // view would fight the drag that closes the sheet).
          if (box.maxHeight < 620 && box.maxWidth >= box.maxHeight * 1.4) {
            const gap = 32.0;
            final side = math
                .min(box.maxHeight - 16, (box.maxWidth - 48) * 0.4)
                .clamp(96.0, 380.0);
            final rest = math.min(520.0, box.maxWidth - 48 - side - gap);
            return Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  cover(side),
                  const SizedBox(width: gap),
                  SizedBox(
                    width: rest,
                    height: box.maxHeight - 16,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SizedBox(width: rest, child: controls),
                    ),
                  ),
                ],
              ),
            );
          }
          // Too short for a useful cover above the controls, and too narrow to put it beside
          // them: scroll.
          if (box.maxHeight < 620) {
            return SingleChildScrollView(
              padding: padding,
              child: column([cover(140), const SizedBox(height: 20), controls]),
            );
          }
          // The controls take what they need; the cover fills the rest, so the page fits the
          // screen exactly and never scrolls (which also fought the drag that closes it). Wide
          // windows keep the cover at its size and centre the whole column instead.
          return Padding(
            padding: padding,
            child: column([
              Flexible(
                fit: wide ? FlexFit.loose : FlexFit.tight,
                child: LayoutBuilder(
                  builder: (context, room) {
                    final art = cover(
                      math
                          .min(room.maxWidth, room.maxHeight)
                          .clamp(120.0, 380.0),
                    );
                    return wide ? art : Center(child: art);
                  },
                ),
              ),
              const SizedBox(height: 20),
              controls,
            ]),
          );
        },
      ),
    );
    if (!sidePane) return main;
    // The player and its chapters as one group in the middle, the chapters on a card next to
    // the controls rather than against the window's far edge. Both have fixed widths so the
    // group as a whole is centred.
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 568, child: main),
          SizedBox(
            width: 400,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 24, kToolbarHeight),
                // A Material, so the rows' hover and click marks show on the card.
                child: Material(
                  color: scheme.surfaceContainerHigh.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(16),
                  clipBehavior: Clip.antiAlias,
                  child: _AfterOpening(
                    child: MarksPane(player: player, entry: entry),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void _showMarks(
    BuildContext context,
    AudiobookPlayer player,
    LibraryEntry entry,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.7,
        child: MarksPane(
          player: player,
          entry: entry,
          onPicked: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}

/// The book's chapters, the current one marked; picking one plays it.
class ChapterList extends StatelessWidget {
  const ChapterList({
    super.key,
    required this.player,
    required this.entry,
    this.onPicked,
  });

  final AudiobookPlayer player;
  final LibraryEntry entry;
  final VoidCallback? onPicked;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return ListenableBuilder(
      // The current chapter moves while chapters inside one file play.
      listenable: player.current,
      builder: (context, _) => ListView.builder(
        itemCount: entry.book.chapters.length,
        itemBuilder: (context, i) {
          final here = i == entry.chapterIndex;
          return ListTile(
            selected: here,
            leading: SizedBox(
              width: 32,
              child: here
                  ? Icon(Icons.graphic_eq, color: primary)
                  : Text('${i + 1}', textAlign: TextAlign.center),
            ),
            title: Text(
              entry.book.chapters[i].title,
              style: here ? const TextStyle(fontWeight: FontWeight.w600) : null,
            ),
            onTap: () {
              onPicked?.call();
              player.playChapter(i);
            },
          );
        },
      ),
    );
  }
}

class _Titles extends StatelessWidget {
  const _Titles({required this.entry, this.oneLine = false});
  final LibraryEntry entry;

  /// One line each (a phone on its side) instead of up to two.
  final bool oneLine;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final chapters = entry.book.chapters;
    return Column(
      children: [
        Text(
          chapters[entry.chapterIndex].title,
          textAlign: TextAlign.center,
          maxLines: oneLine ? 1 : 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 4),
        Text(
          [
            entry.book.title,
            if (entry.book.byline.isNotEmpty) entry.book.byline,
          ].join(' · '),
          textAlign: TextAlign.center,
          maxLines: oneLine ? 1 : 2,
          overflow: TextOverflow.ellipsis,
          style: bookTitle(
            theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (chapters.length > 1)
          Text(
            'Chapter ${entry.chapterIndex + 1} of ${chapters.length}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
      ],
    );
  }
}

/// Loading, "still downloading" and error states, with a retry button.
class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.player});
  final AudiobookPlayer player;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ValueListenableBuilder<PlayerStatus>(
      valueListenable: player.status,
      builder: (context, status, _) {
        return switch (status.phase) {
          PlayerPhase.loading => Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                status.message ?? 'Getting the audio…',
                textAlign: TextAlign.center,
              ),
            ),
          ),
          PlayerPhase.downloading || PlayerPhase.error => Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    status.message ?? '',
                    // A long message must not push the card off the screen.
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                    style: status.phase == PlayerPhase.error
                        ? TextStyle(color: theme.colorScheme.error)
                        : null,
                  ),
                  if (status.phase == PlayerPhase.downloading) ...[
                    const SizedBox(height: 10),
                    LinearProgressIndicator(value: status.progress),
                  ],
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: player.retry,
                      child: const Text('Try now'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          _ => const SizedBox.shrink(),
        };
      },
    );
  }
}

class PlayerSeekBar extends StatefulWidget {
  const PlayerSeekBar({super.key, required this.player, this.compact = false});
  final AudiobookPlayer player;

  /// One line, times beside the slider (the desktop player bar).
  final bool compact;

  @override
  State<PlayerSeekBar> createState() => _PlayerSeekBarState();
}

class _PlayerSeekBarState extends State<PlayerSeekBar> {
  /// Where the thumb is while dragging; null otherwise.
  double? _dragging;

  /// The track with the chapter starts and bookmarks inside the open file ([max] ms long).
  MarkedTrackShape? _marks(ColorScheme scheme, double max) {
    final entry = widget.player.current.value;
    if (entry == null || max <= 0) return null;
    final chapters = entry.book.chapters;
    final here = chapters[entry.chapterIndex];
    bool inFile(int i) =>
        i == entry.chapterIndex || chapters[i].sharesFileWith(here);
    double at(Duration d) => (d.inMilliseconds / max).clamp(0.0, 1.0);
    return MarkedTrackShape(
      chapters: [
        for (final c in chapters)
          if (c.sharesFileWith(here) &&
              (c.start ?? Duration.zero) > Duration.zero)
            at(c.start!),
      ],
      bookmarks: [
        for (final m in entry.bookmarks)
          if (inFile(m.chapterIndex)) at(m.position),
      ],
      gapColor: scheme.surface,
      bookmarkColor: scheme.tertiary,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
      // Every digit as wide as the others, so the times don't jiggle as they count.
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return StreamBuilder<Duration>(
      stream: widget.player.positionStream,
      initialData: widget.player.position,
      builder: (context, snap) {
        final total = widget.player.duration ?? Duration.zero;
        final position = snap.data ?? Duration.zero;
        final max = total.inMilliseconds.toDouble();
        final value = (_dragging ?? position.inMilliseconds.toDouble()).clamp(
          0.0,
          max,
        );
        final shown = Duration(milliseconds: value.round());
        final speed = widget.player.speed;
        final left = total - shown;
        final remaining = total == Duration.zero
            ? '--:--'
            : '-${formatDuration(Duration(milliseconds: (left.inMilliseconds / speed).round()))}';
        final slider = SliderTheme(
          data: SliderTheme.of(context)
              .copyWith(trackShape: _marks(theme.colorScheme, max)),
          child: Slider(
            // Under the controls in the player bar: no room for the default 48 px.
            padding: widget.compact
                ? const EdgeInsets.symmetric(horizontal: 12, vertical: 4)
                : null,
            value: max > 0 ? value : 0,
            max: max > 0 ? max : 1,
            onChanged: max > 0 ? (v) => setState(() => _dragging = v) : null,
            onChangeEnd: (v) {
              HapticFeedback.selectionClick();
              widget.player.seek(Duration(milliseconds: v.round()));
              setState(() => _dragging = null);
            },
          ),
        );
        if (widget.compact) {
          return Row(
            children: [
              Text(formatDuration(shown), style: muted),
              Expanded(child: slider),
              Text(remaining, style: muted),
            ],
          );
        }
        return Column(
          children: [
            slider,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Text(formatDuration(shown), style: muted),
                  const Spacer(),
                  Text(remaining, style: muted),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class PlayerTransport extends StatelessWidget {
  const PlayerTransport({
    super.key,
    required this.player,
    required this.entry,
    this.compact = false,
  });
  final AudiobookPlayer player;
  final LibraryEntry entry;

  /// Smaller buttons, packed together (the desktop player bar).
  final bool compact;

  /// A light tick under the finger on phones (desktops have no haptics: nothing happens).
  static void _tap(Future<void> Function() action) {
    HapticFeedback.lightImpact();
    action();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final k = compact ? 0.7 : 1.0;
    return Row(
      mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          tooltip: 'Previous chapter',
          iconSize: 30 * k,
          onPressed: () => _tap(player.skipToPrevious),
          icon: const Icon(Icons.skip_previous_rounded),
        ),
        IconButton(
          tooltip: 'Back 15 seconds (←)',
          iconSize: 34 * k,
          onPressed: () => _tap(player.rewind),
          icon: const Icon(Icons.replay),
        ),
        StreamBuilder<bool>(
          stream: player.playingStream,
          initialData: player.playing,
          builder: (_, snap) => IconButton.filled(
            tooltip: snap.data == true ? 'Pause (Space)' : 'Play (Space)',
            iconSize: compact ? 30 : 44,
            style: IconButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              minimumSize: Size.square(compact ? 44 : 76),
            ),
            onPressed: player.togglePlay,
            icon: Icon(
              snap.data == true
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded,
            ),
          ),
        ),
        IconButton(
          tooltip: 'Forward 30 seconds (→)',
          iconSize: 34 * k,
          onPressed: () => _tap(player.fastForward),
          icon: const Icon(Icons.forward_30),
        ),
        IconButton(
          tooltip: 'Next chapter',
          iconSize: 30 * k,
          onPressed: entry.chapterIndex + 1 < entry.book.chapters.length
              ? () => _tap(player.skipToNext)
              : null,
          icon: const Icon(Icons.skip_next_rounded),
        ),
      ],
    );
  }
}

/// Builds [child] once the page has finished opening, fading it in: the first frame of the
/// opening has enough to build already.
class _AfterOpening extends StatefulWidget {
  const _AfterOpening({required this.child});
  final Widget child;

  @override
  State<_AfterOpening> createState() => _AfterOpeningState();
}

class _AfterOpeningState extends State<_AfterOpening> {
  Animation<double>? _opening;
  bool _open = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    final opening = route?.animation;
    if (opening == _opening) return;
    _opening?.removeStatusListener(_check);
    _opening = opening;
    opening?.addStatusListener(_check);
    // Already open (rebuilt later, or no route animation): no waiting. A route is first built
    // offstage, for heroes to measure, and then looks finished: that build doesn't count.
    if (opening == null || (opening.isCompleted && route?.offstage != true)) {
      _open = true;
    }
  }

  void _check(AnimationStatus status) {
    if (_open || status != AnimationStatus.completed) return;
    if (mounted) setState(() => _open = true);
  }

  @override
  void dispose() {
    _opening?.removeStatusListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: _open ? 1 : 0,
    duration: const Duration(milliseconds: 200),
    child: _open ? widget.child : const SizedBox.expand(),
  );
}

/// Driving mode is for phones (in a car holder), not computers, whatever the window's size.
final _phone = Platform.isAndroid || Platform.isIOS;

/// The cover that flies from the player bar into the player and back.
const playerCoverTag = 'player-cover';

/// The flying cover starts as the player bar's copy, already decoded (a fresh decode would
/// flash the placeholder on the first frame), then turns into the copy decoded at the player's
/// size, so it stays sharp on the way; the player's own cover lands on that same copy.
Widget coverInFlight(
  BuildContext context,
  Animation<double> animation,
  HeroFlightDirection direction,
  BuildContext fromHero,
  BuildContext toHero,
) {
  final push = direction == HeroFlightDirection.push;
  final cover = ((push ? fromHero : toHero).widget as Hero).child as BookCover;
  final ratio = MediaQuery.devicePixelRatioOf(context);
  final small = BookCover.decodeWidthFor((cover.size ?? 56) * ratio);
  final player = (push ? toHero : fromHero).findRenderObject();
  final big = player is RenderBox && player.hasSize
      ? BookCover.decodeWidthFor(player.size.width * ratio)
      : small;
  // The flight is drawn above the pages, outside their Material: the placeholder's title needs
  // one for its text style.
  return Material(
    type: MaterialType.transparency,
    // Back to the bar, the player's sharp copy is already decoded.
    child: _FlightCover(cover: cover, first: push ? small : big, then: big),
  );
}

class _FlightCover extends StatefulWidget {
  const _FlightCover({
    required this.cover,
    required this.first,
    required this.then,
  });

  final BookCover cover;
  final int first;
  final int then;

  @override
  State<_FlightCover> createState() => _FlightCoverState();
}

class _FlightCoverState extends State<_FlightCover> {
  late int _width = widget.first;

  @override
  void initState() {
    super.initState();
    if (widget.first != widget.then) {
      // BookCover keeps the small picture until the sharp one is decoded.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _width = widget.then);
      });
    }
  }

  @override
  Widget build(BuildContext context) => BookCover(
    title: widget.cover.title,
    url: widget.cover.url,
    radius: 12,
    decodeWidth: _width,
  );
}

/// Builds with the open book, again only when another book is opened (a book that plays on is
/// the same object, with its chapter and marks changing inside).
class _OnNewBook extends StatefulWidget {
  const _OnNewBook({required this.current, required this.builder});

  final ValueListenable<LibraryEntry?> current;
  final Widget Function(BuildContext context, LibraryEntry? entry) builder;

  @override
  State<_OnNewBook> createState() => _OnNewBookState();
}

class _OnNewBookState extends State<_OnNewBook> {
  late LibraryEntry? _entry = widget.current.value;

  @override
  void initState() {
    super.initState();
    widget.current.addListener(_check);
  }

  @override
  void dispose() {
    widget.current.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (!identical(widget.current.value, _entry)) {
      setState(() => _entry = widget.current.value);
    }
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _entry);
}

/// Opens the player as a page of its own: in wide windows (phones unfold it from the mini player,
/// see PlayerSheet). It rises a little and fades in where it will be while the cover flies into
/// place.
class PlayerRoute extends PageRoute<void> {
  PlayerRoute() : super(fullscreenDialog: true);

  /// While the route moves, the page is drawn once and that picture moves: redrawing the whole
  /// player (cover, blurred background) on every frame stutters on big screens.
  final _snapshot = SnapshotController();

  @override
  void install() {
    super.install();
    animation!.addStatusListener(_snapshotWhileMoving);
  }

  void _snapshotWhileMoving(AnimationStatus status) {
    _snapshot.allowSnapshotting = status.isAnimating;
    // Closing: the cover starts flying only after the first frame, so the picture taken then
    // still holds it and a second cover would leave with the page. Once the flight has
    // started (the post-frame callbacks have all run), the picture is taken again without it.
    if (status == AnimationStatus.reverse) {
      SchedulerBinding.instance.addPostFrameCallback(
        (_) => scheduleMicrotask(_snapshot.clear),
      );
    }
  }

  @override
  void dispose() {
    animation?.removeStatusListener(_snapshotWhileMoving);
    _snapshot.dispose();
    super.dispose();
  }

  @override
  Color? get barrierColor => null;

  @override
  String? get barrierLabel => null;

  @override
  bool get maintainState => true;

  @override
  Duration get transitionDuration => const Duration(milliseconds: 400);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 350);

  /// The controller itself eases, so the page and the cover's flight (which follows the route's
  /// animation as is) move as one.
  static const _ease = Easing.emphasizedDecelerate;

  @override
  TickerFuture didPush() {
    super.didPush();
    return controller!.animateTo(1, duration: transitionDuration, curve: _ease);
  }

  @override
  bool didPop(void result) {
    final popped = super.didPop(result);
    controller!.animateBack(
      0,
      duration: reverseTransitionDuration * controller!.value,
      curve: _ease,
    );
    return popped;
  }

  @override
  Widget buildPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
  ) => const NowPlayingScreen();

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeTransition(
    opacity: animation,
    child: SlideTransition(
      position: Tween(
        begin: const Offset(0, 0.04),
        end: Offset.zero,
      ).animate(animation),
      child: SnapshotWidget(
        controller: _snapshot,
        mode: SnapshotMode.permissive,
        child: child,
      ),
    ),
  );
}

/// Once the book has ended: the next one of its series, to open (its page, where Play picks a
/// version). Nothing starts by itself.
class _NextInSeries extends StatelessWidget {
  const _NextInSeries({required this.player, required this.entry});
  final AudiobookPlayer player;
  final LibraryEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ValueListenableBuilder(
      valueListenable: player.nextInSeries,
      builder: (context, next, _) {
        if (next == null || !entry.finished) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  BookCover(
                    title: next.book.title,
                    url: next.book.cover,
                    size: 56,
                    radius: 8,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Next in the series',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        Text(
                          next.book.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: bookTitle(theme.textTheme.titleSmall),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: () => openNextInSeries(next.addon, next.book),
                    child: const Text('Open'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Closes the player (when open) and shows the next book's page.
void openNextInSeries(InstalledAddon addon, BookSummary book) {
  final navigator = navigatorKey.currentState;
  if (navigator == null) return;
  PlayerSheet.foldAll();
  navigator.popUntil((route) => route is! PlayerRoute);
  openBook(navigator.context, addon, book);
}
