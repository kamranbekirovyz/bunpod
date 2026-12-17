import 'dart:async';

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

// The transcript, keeping the paragraph being spoken in view until the
// listener scrolls away. Tapping a paragraph or the pill follows again.
class PlayerTranscriptList extends StatefulWidget {
  const PlayerTranscriptList({
    super.key,
    required this.episode,
    required this.lines,
    required this.scheme,
  });

  final Episode episode;
  final List<TranscriptLine> lines;
  final ColorScheme scheme;

  @override
  State<PlayerTranscriptList> createState() => _PlayerTranscriptListState();
}

class _PlayerTranscriptListState extends State<PlayerTranscriptList> {
  // how far down the screen the spoken paragraph sits
  static const double _anchor = 0.2;
  static const Duration _glide = Duration(milliseconds: 700);

  final ValueNotifier<int> _current = ValueNotifier(-1);
  final ValueNotifier<bool> _following = ValueNotifier(true);
  final ValueNotifier<bool> _playing = ValueNotifier(false);

  // a tapped paragraph is being seeked to, the player still reports the old
  // place meanwhile
  bool _seeking = false;

  late List<GlobalKey> _keys;
  late List<String> _speakers;
  late List<int> _voices;
  late Map<String, String?> _photos;
  late final StreamSubscription<Duration> _positions;
  late final StreamSubscription<Playback> _playback;

  // the feed's length can be missing or shorter than the transcript
  Duration get _end {
    final Duration total = widget.episode.total;
    final Duration last = widget.lines.isEmpty
        ? Duration.zero
        : widget.lines.last.start + const Duration(seconds: 30);

    return total > last ? total : last;
  }

  PlayerCubit get _player {
    return locator<PlayerCubit>();
  }

  @override
  void initState() {
    super.initState();
    _prepare();

    final String? id = widget.episode.id;
    final bool loaded = _player.state.episode?.id == id;

    _current.value = _indexAt(
      loaded
          ? _player.currentPosition
          : _player.state.positions[id] ?? widget.episode.listened,
    );
    _positions = _player.position.listen(_onPosition);
    _onPlayback(_player.state);
    _playback = _player.stream.listen(_onPlayback);

    // nothing is laid out before the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _reveal(animate: false);
    });
  }

  @override
  void didUpdateWidget(PlayerTranscriptList oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!identical(oldWidget.lines, widget.lines)) _prepare();
  }

  @override
  void dispose() {
    _positions.cancel();
    _playback.cancel();
    _playing.dispose();
    _current.dispose();
    _following.dispose();
    super.dispose();
  }

  void _prepare() {
    _keys = List.generate(widget.lines.length, (_) {
      return GlobalKey();
    });
    _speakers = widget.lines
        .map((line) {
          return line.speaker;
        })
        .whereType<String>()
        .toSet()
        .toList();
    _voices = widget.lines.map((line) {
      return _speakers.indexOf(line.speaker ?? '');
    }).toList();
    _photos = {
      for (final String speaker in _speakers) speaker: _photoOf(speaker),
    };
  }

  void _onPlayback(Playback playback) {
    _playing.value =
        playback.playing && playback.episode?.id == widget.episode.id;
  }

  // The listed person a transcript name belongs to. Transcripts often
  // write only the first name.
  String? _photoOf(String speaker) {
    final String wanted = speaker.trim().toLowerCase();
    if (wanted.isEmpty) return null;

    for (final Person person in widget.episode.people ?? const <Person>[]) {
      final String name = (person.name ?? '').trim().toLowerCase();
      if (name.isEmpty) continue;

      if (name == wanted ||
          name.startsWith('$wanted ') ||
          wanted.startsWith('$name ') ||
          name.split(' ').first == wanted.split(' ').first) {
        return person.image;
      }
    }

    return null;
  }

  // last paragraph that already started
  int _indexAt(Duration position) {
    return widget.lines.lastIndexWhere((line) {
      return line.start <= position;
    });
  }

  void _onPosition(Duration position) {
    final Playback playback = _player.state;

    if (playback.episode?.id != widget.episode.id) return;
    if (_seeking) return;

    // a loading player reports 0 before it seeks to the saved place
    if (playback.loading && position == Duration.zero) return;

    _show(position);
  }

  void _show(Duration position) {
    final int index = _indexAt(position);
    if (index == _current.value) return;

    debugPrint(
      '[transcript] spoken ${_current.value} -> $index at $position, '
      'following ${_following.value}',
    );

    _current.value = index;

    if (_following.value) _reveal(animate: true);
  }

  void _reveal({required bool animate}) {
    final int index = _current.value;
    if (index < 0 || index >= _keys.length) return;

    final BuildContext? target = _keys[index].currentContext;

    debugPrint(
      '[transcript] reveal $index animate $animate found ${target != null}',
    );

    if (target == null) return;

    final bool still = MediaQuery.disableAnimationsOf(context);

    Scrollable.ensureVisible(
      target,
      alignment: _anchor,
      duration: animate && !still ? _glide : Duration.zero,
      curve: Curves.easeInOutCubicEmphasized,
    );
  }

  bool _onUserScroll(UserScrollNotification notification) {
    // only a finger does this, our own glide does not
    debugPrint('[transcript] user scroll ${notification.direction}');

    if (notification.direction != .idle) _following.value = false;

    return false;
  }

  // the rail moved to a paragraph, nothing plays until one is tapped
  void _scrub(int index) {
    final BuildContext? target = _keys[index].currentContext;
    if (target == null) return;

    _following.value = false;

    Scrollable.ensureVisible(
      target,
      alignment: _anchor,
    );
  }

  Future<void> _play(TranscriptLine line) async {
    HapticsHelper.light();

    debugPrint('[transcript] tap ${line.start}');

    _seeking = true;
    // the tapped paragraph stays under the finger, the next one glides
    // into place
    _current.value = _indexAt(line.start);
    _following.value = true;

    try {
      await _player.seekEpisode(widget.episode, line.start);
      await _player.play(widget.episode);
    } finally {
      _seeking = false;
    }

    debugPrint('[transcript] seek done, player at ${_player.currentPosition}');
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = widget.scheme;
    final List<TranscriptLine> lines = widget.lines;
    final double bottom = BottomPadding.of(context) + PlayerMiniBar.reserved;

    return Stack(
      children: [
        NotificationListener<UserScrollNotification>(
          onNotification: _onUserScroll,
          // the rail stands in for the scrollbar
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              scrollbars: false,
            ),
            // all laid out at once, so any paragraph can be scrolled to
            child: SingleChildScrollView(
              padding: .fromLTRB(8, 0, 22, bottom + 16),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  for (int index = 0; index < lines.length; index++)
                    PlayerTranscriptTile(
                      key: _keys[index],
                      line: lines[index],
                      index: index,
                      current: _current,
                      playing: _playing,
                      image: _photos[lines[index].speaker],
                      named:
                          index == 0 ||
                          lines[index - 1].speaker != lines[index].speaker,
                      voice: _voices[index],
                      scheme: cs,
                      onTap: () {
                        _play(lines[index]);
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 0,
          bottom: bottom + 8,
          width: PlayerTranscriptRail.width,
          child: PlayerTranscriptRail(
            lines: lines,
            voices: _voices,
            photos: _photos,
            current: _current,
            end: _end,
            scheme: cs,
            onScrub: _scrub,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: bottom,
          child: Center(
            child: PlayerTranscriptFollow(
              following: _following,
              scheme: cs,
              onTap: () {
                HapticsHelper.light();

                _following.value = true;
                _reveal(animate: true);
              },
            ),
          ),
        ),
      ],
    );
  }
}
