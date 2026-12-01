import 'dart:async';
import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:material_ui/material_ui.dart';

class OpmlCoverDeck extends StatefulWidget {
  const OpmlCoverDeck({
    super.key,
    required this.channels,
    required this.complete,
    required this.onSettled,
  });

  final List<Channel> channels;
  final bool complete;
  final VoidCallback onSettled;

  @override
  State<OpmlCoverDeck> createState() => _OpmlCoverDeckState();
}

class _OpmlCoverDeckState extends State<OpmlCoverDeck> {
  static const int _visible = 5;
  static const int _busy = 2;

  static const Duration _pace = Duration(milliseconds: 220);
  static const Duration _busyPace = Duration(milliseconds: 110);
  static const Duration _lastPace = Duration(milliseconds: 60);
  static const Duration _rest = Duration(milliseconds: 500);
  static const Duration _longestWait = Duration(milliseconds: 1500);

  late final ValueNotifier<List<Channel>> _shown = ValueNotifier<List<Channel>>(
    widget.channels,
  );

  final List<Channel> _queue = [];

  Timer? _next;
  Timer? _limit;
  int _loading = 0;
  bool _settled = false;

  @override
  void initState() {
    super.initState();
    // everything can be done before first frame
    if (widget.complete) _complete();
  }

  @override
  void didUpdateWidget(OpmlCoverDeck old) {
    super.didUpdateWidget(old);

    for (final Channel channel in widget.channels.skip(old.channels.length)) {
      _load(channel);
    }

    if (widget.complete && !old.complete) _complete();
  }

  @override
  void dispose() {
    _next?.cancel();
    _limit?.cancel();
    _shown.dispose();
    super.dispose();
  }

  void _complete() {
    // slow cover should not hold everyone
    _limit = Timer(_longestWait, _settle);
    _showNext();
  }

  // shown only after its cover is ready
  Future<void> _load(Channel channel) async {
    final String image = channel.image ?? '';
    if (image.isEmpty) return;

    _loading++;

    final bool loaded = await _precache(image, OpmlDeckCover.maxSize);
    if (!mounted) return;

    _loading--;
    if (loaded) _queue.add(channel);
    _showNext();

    // small one is for the results page
    if (loaded) _precache(image, OpmlCoverStack.size).ignore();
  }

  Future<bool> _precache(String image, double width) async {
    if (!mounted) return false;

    bool loaded = true;

    await precacheImage(
      SmoothImage.providerOf(context, image, width: width),
      context,
      onError: (_, _) {
        loaded = false;
      },
    );

    return loaded;
  }

  // or big covers push small ones out of memory
  void _forgetHidden() {
    final int hidden = _shown.value.length - _visible - 1;
    if (hidden < 0) return;

    SmoothImage.providerOf(
      context,
      _shown.value[hidden].image ?? '',
      width: OpmlDeckCover.maxSize,
    ).evict();
  }

  // one at a time, or they break each other
  void _showNext() {
    if (_next?.isActive ?? false) return;

    if (_queue.isEmpty) {
      if (widget.complete && _loading == 0) _next = Timer(_rest, _settle);
      return;
    }

    HapticsHelper.selection();
    _shown.value = [..._shown.value, _queue.removeAt(0)];
    _forgetHidden();

    _next = Timer(_paceNow, _showNext);
  }

  Duration get _paceNow {
    // everything is done, so hurry
    if (widget.complete) return _lastPace;

    return _queue.length > _busy ? _busyPace : _pace;
  }

  void _settle() {
    if (_settled) return;

    _settled = true;
    widget.onSettled();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Channel>>(
      valueListenable: _shown,
      builder: (context, channels, _) {
        if (channels.isEmpty) {
          return Center(
            child: SizedBox.square(
              dimension: 120,
              child: LoadingIndicator.contained(),
            ),
          );
        }

        final int last = channels.length - 1;
        final int first = math.max(0, channels.length - _visible);

        return Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final double size = math.min(
                    OpmlDeckCover.maxSize,
                    constraints.biggest.shortestSide * 0.7,
                  );

                  return Stack(
                    alignment: .center,
                    clipBehavior: .none,
                    children: [
                      for (int i = first; i <= last; i++)
                        OpmlDeckCover(
                          key: ValueKey<int?>(channels[i].id),
                          channel: channels[i],
                          size: size,
                          depth: last - i,
                          side: i.isEven ? 1 : -1,
                        ),
                    ],
                  );
                },
              ),
            ),
            OpmlArrivedName(show: channels.last),
          ],
        );
      },
    );
  }
}
