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
  final ValueNotifier<PlayerSection> _section = ValueNotifier(.chapters);

  // distance between closed and open, known after layout
  double _travel = 1;

  // a list inside is dragging the sheet down
  bool _pulled = false;

  @override
  void initState() {
    super.initState();
    _extent = SingleMotionController(
      motion: const MaterialSpringMotion.expressiveSpatialDefault(),
      vsync: this,
    );
    _section.addListener(_onSection);
  }

  // the file is big, fetched only once the tab is looked at
  void _onSection() {
    if (_section.value != .transcript) return;
    if (widget.transcript.state is! ViewIdle) return;

    widget.transcript.load(widget.episode);
  }

  @override
  void dispose() {
    _extent.dispose();
    _open.dispose();
    _section.dispose();
    super.dispose();
  }

  void _settle(bool open, {double velocity = 0}) {
    if (open != _open.value) HapticsHelper.light();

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
                  child: Material(
                    // softer than the container, still solid
                    color: Color.alphaBlend(
                      cs.tertiaryContainer.withValues(alpha: 0.15),
                      cs.surface,
                    ),
                    elevation: 16,
                    shadowColor: cs.shadow,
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
                                        physics: const ClampingScrollPhysics(),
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
              ],
            ),
          );
        },
      ),
    );
  }
}
