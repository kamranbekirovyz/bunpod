import 'dart:async';
import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

// The episode's people as overlapping photos, standing in for the tab icon.
// When there are more than fit, they take turns.
class PlayerPeopleStack extends StatefulWidget {
  const PlayerPeopleStack({
    super.key,
    required this.images,
    required this.open,
    required this.wide,
    required this.ring,
    required this.scheme,
  });

  final List<String> images;

  // the sheet is up, photos pop in one after another
  final ValueListenable<bool> open;

  // the selected tab has room for one more
  final bool wide;

  // the tab's own colour, so each photo looks cut out of the next
  final Color ring;
  final ColorScheme scheme;

  @override
  State<PlayerPeopleStack> createState() => _PlayerPeopleStackState();
}

class _PlayerPeopleStackState extends State<PlayerPeopleStack> {
  static const double _size = 20;
  static const double _ring = 1.5;
  static const double _box = _size + _ring * 2;
  static const Duration _every = Duration(seconds: 4);

  // how many turns were taken
  final ValueNotifier<int> _turn = ValueNotifier(0);

  late final Timer _timer;

  int get _slots {
    return math.min(widget.images.length, widget.wide ? 3 : 2);
  }

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(_every, (_) {
      // nobody is waiting for a turn, or nobody is looking
      if (!widget.open.value || widget.images.length <= _slots) return;

      _turn.value++;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> images = widget.images;
    final int slots = _slots;
    final double step = widget.wide ? 15 : 11;
    final bool still = MediaQuery.disableAnimationsOf(context);

    return SizedBox(
      width: _box + step * (slots - 1),
      height: _box,
      child: ListenableBuilder(
        listenable: Listenable.merge([widget.open, _turn]),
        builder: (context, _) {
          return Stack(
            clipBehavior: .none,
            children: [
              for (int slot = 0; slot < slots; slot++)
                // keyed by photo: one that stays slides to its new place,
                // a new one pops in
                AnimatedPositioned(
                  key: ValueKey(images[(_turn.value + slot) % images.length]),
                  left: step * slot,
                  duration: still
                      ? Duration.zero
                      : const Duration(milliseconds: 450),
                  curve: Curves.easeOutBack,
                  child: SingleMotionBuilder(
                    // each one a touch softer, so they land in turn
                    motion:
                        const MaterialSpringMotion.expressiveSpatialDefault()
                            .copyWith(stiffness: 520 / (1 + slot * 0.9)),
                    from: 0,
                    value: widget.open.value ? 1.0 : 0.0,
                    active: !still,
                    builder: (context, pop, child) {
                      return Transform.scale(
                        scale: pop < 0 ? 0 : pop,
                        child: child,
                      );
                    },
                    child: Container(
                      width: _box,
                      height: _box,
                      padding: const .all(_ring),
                      decoration: BoxDecoration(
                        color: widget.ring,
                        shape: .circle,
                      ),
                      child: ClipOval(
                        child: SmoothImage(
                          url: images[(_turn.value + slot) % images.length],
                          width: _size,
                          height: _size,
                          placeholderColor: widget.scheme.secondaryContainer,
                          errorChild: Icon(
                            Icons.person_rounded,
                            size: 14,
                            color: widget.scheme.onSecondaryContainer,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
