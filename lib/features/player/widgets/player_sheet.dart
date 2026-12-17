import 'dart:async';

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class PlayerSheet extends StatefulWidget {
  const PlayerSheet({
    super.key,
    required this.episode,
    required this.chapters,
    required this.transcript,
    required this.scheme,
    required this.child,
  });

  final Episode episode;
  final ChaptersCubit chapters;
  final TranscriptCubit transcript;
  final ColorScheme scheme;
  final Widget child;

  static const double _gap = 16;
  static const double _flick = 0.7;

  // how far the closed sheet lifts to show it can be opened
  static const double _peek = 48;

  // space the page leaves at its bottom for the closed sheet
  static double reservedOf(BuildContext context) {
    return _gap +
        PlayerSheetHandle.height +
        MediaQuery.viewPaddingOf(context).bottom;
  }

  @override
  State<PlayerSheet> createState() => _PlayerSheetState();
}

class _PlayerSheetState extends State<PlayerSheet>
    with SingleTickerProviderStateMixin {
  // 0 closed, 1 open
  late final SingleMotionController _extent;
  final ValueNotifier<bool> _open = ValueNotifier(false);

  // far enough up for the tabs to be seen, also mid-drag
  final ValueNotifier<bool> _raised = ValueNotifier(false);
  final ValueNotifier<PlayerSection> _section = ValueNotifier(.notes);

  // distance between closed and open, known after layout
  double _travel = 1;

  // a list inside is dragging the sheet down
  bool _pulled = false;

  // peeks up and down until the sheet was opened once, ever
  Timer? _peekTimer;
  bool _peeking = false;
  bool _dragging = false;

  @override
  void initState() {
    super.initState();
    _extent = SingleMotionController(
      motion: const MaterialSpringMotion.expressiveSpatialDefault(),
      vsync: this,
    );
    _section.addListener(_onSection);
    _extent.addListener(_onExtent);

    if (!locator<PreferencesLocalData>().detailsOpened) {
      // after the page has slid in
      _peekTimer = Timer(const Duration(milliseconds: 900), _peekUp);
    }
  }

  void _peekUp() {
    final bool idle =
        !_dragging &&
        ModalRoute.of(context)?.isCurrent == true &&
        !MediaQuery.disableAnimationsOf(context);

    if (idle) {
      _peeking = true;
      _extent.animateTo(PlayerSheet._peek / _travel);
    }

    _peekTimer = Timer(const Duration(milliseconds: 450), _peekDown);
  }

  void _peekDown() {
    // a finger may have taken over meanwhile
    if (_peeking) _extent.animateTo(0);

    _peeking = false;
    _peekTimer = Timer(const Duration(milliseconds: 2000), _peekUp);
  }

  void _onExtent() {
    _raised.value = _extent.value > 0.3;
  }

  // the file is big, fetched only once the tab is looked at
  void _onSection() {
    if (_section.value != .transcript) return;
    if (widget.transcript.state is! ViewIdle) return;

    widget.transcript.load(widget.episode);
  }

  @override
  void dispose() {
    _peekTimer?.cancel();
    _extent.dispose();
    _open.dispose();
    _raised.dispose();
    _section.dispose();
    super.dispose();
  }

  void _settle(bool open, {double velocity = 0}) {
    if (open != _open.value) HapticsHelper.light();

    _dragging = false;
    _peeking = false;

    // found it, no more peeking
    if (open && _peekTimer != null) {
      _peekTimer?.cancel();
      _peekTimer = null;
      locator<PreferencesLocalData>().cacheDetailsOpened();
    }

    _open.value = open;
    _extent.animateTo(open ? 1 : 0, withVelocity: velocity);
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;

    // a list at its top, pulled down, takes the sheet with it
    if (notification is OverscrollNotification &&
        notification.dragDetails != null &&
        notification.overscroll < 0) {
      _pulled = true;
      _extent.stop();
      _extent.value = (_extent.value + notification.overscroll / _travel).clamp(
        0.0,
        1.0,
      );
    }

    if (notification is ScrollEndNotification && _pulled) {
      _pulled = false;

      final double velocity =
          -(notification.dragDetails?.primaryVelocity ?? 0) / _travel;

      _settle(
        velocity.abs() > PlayerSheet._flick
            ? velocity > 0
            : _extent.value > 0.5,
        velocity: velocity,
      );
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = widget.scheme;

    // the show's colour, darkened, reads cleaner than plain black
    final Color tint = Color.alphaBlend(
      cs.primary.withValues(alpha: 0.3),
      cs.shadow,
    );
    final EdgeInsets insets = MediaQuery.viewPaddingOf(context);

    return ValueListenableBuilder<bool>(
      valueListenable: _open,
      builder: (context, open, child) {
        return PopScope(
          canPop: !open,
          onPopInvokedWithResult: (didPop, _) {
            // back closes the sheet first
            if (!didPop) _settle(false);
          },
          child: child!,
        );
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double closedTop =
              constraints.maxHeight - PlayerSheetHandle.height - insets.bottom;
          final double height = constraints.maxHeight - insets.top;

          _travel = closedTop - insets.top;

          return GestureDetector(
            behavior: .translucent,
            onVerticalDragStart: (_) {
              _dragging = true;
              _peeking = false;
              _extent.stop();
            },
            onVerticalDragUpdate: (details) {
              _extent.value = (_extent.value - details.delta.dy / _travel)
                  .clamp(0.0, 1.0);
            },
            onVerticalDragEnd: (details) {
              // up is negative for the finger, positive for the sheet
              final double velocity = -(details.primaryVelocity ?? 0) / _travel;

              _settle(
                velocity.abs() > PlayerSheet._flick
                    ? velocity > 0
                    : _extent.value > 0.5,
                velocity: velocity,
              );
            },
            onVerticalDragCancel: () {
              _settle(_extent.value > 0.5);
            },
            child: Stack(
              children: [
                widget.child,
                AnimatedBuilder(
                  animation: _extent,
                  builder: (context, child) {
                    return Positioned(
                      left: 0,
                      right: 0,
                      top: closedTop - _travel * _extent.value,
                      height: height,
                      child: child!,
                    );
                  },
                  child: DecoratedBox(
                    // cast upward, tinted like the page so it is never a grey
                    // smudge, and pulled in so it stays off the controls
                    decoration: BoxDecoration(
                      borderRadius: const .vertical(
                        top: .circular(28),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: tint.withValues(alpha: 0.12),
                          blurRadius: 20,
                          spreadRadius: -6,
                          offset: const Offset(0, -6),
                        ),
                        BoxShadow(
                          color: tint.withValues(alpha: 0.08),
                          blurRadius: 8,
                          spreadRadius: -2,
                          offset: const Offset(0, -2),
                        ),
                        BoxShadow(
                          color: tint.withValues(alpha: 0.06),
                          blurRadius: 1,
                          offset: const Offset(0, -0.5),
                        ),
                      ],
                    ),
                    child: Material(
                      // softer than the container, still solid
                      color: Color.alphaBlend(
                        cs.tertiaryContainer.withValues(alpha: 0.1),
                        cs.surface,
                      ),
                      surfaceTintColor: Colors.transparent,
                      clipBehavior: .antiAlias,
                      shape: const RoundedRectangleBorder(
                        borderRadius: .vertical(
                          top: .circular(28),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: .stretch,
                        children: [
                          PlayerSheetHandle(
                            scheme: cs,
                            onTap: () {
                              _settle(!_open.value);
                            },
                          ),
                          AnimatedBuilder(
                            animation: _extent,
                            builder: (context, child) {
                              // closed, only the handle shows
                              return Opacity(
                                opacity: (_extent.value * 4).clamp(0.0, 1.0),
                                child: child,
                              );
                            },
                            child: Padding(
                              padding: const .fromLTRB(16, 24, 16, 16),
                              child: PlayerSheetTabs(
                                section: _section,
                                people: widget.episode.people ?? const [],
                                open: _raised,
                                scheme: cs,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Stack(
                              children: [
                                NotificationListener<ScrollNotification>(
                                  onNotification: _onScroll,
                                  child: ScrollConfiguration(
                                    // no bounce or stretch, the sheet moves
                                    behavior: ScrollConfiguration.of(context)
                                        .copyWith(
                                          overscroll: false,
                                          physics:
                                              const ClampingScrollPhysics(),
                                        ),
                                    child: PlayerSheetBody(
                                      section: _section,
                                      episode: widget.episode,
                                      chapters: widget.chapters,
                                      transcript: widget.transcript,
                                      scheme: cs,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 16,
                                  right: 16,
                                  bottom: BottomPadding.of(context),
                                  child: PlayerMiniBar(
                                    episode: widget.episode,
                                    scheme: cs,
                                    onTap: () {
                                      _settle(false);
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
