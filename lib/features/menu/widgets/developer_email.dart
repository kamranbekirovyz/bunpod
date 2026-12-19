import 'dart:async';
import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:motor/motor.dart';

class DeveloperEmail extends StatefulWidget {
  const DeveloperEmail({super.key, required this.borderRadius});

  final BorderRadius borderRadius;

  @override
  State<DeveloperEmail> createState() => _DeveloperEmailState();
}

class _DeveloperEmailState extends State<DeveloperEmail> {
  final ValueNotifier<bool> _copied = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _pressed = ValueNotifier<bool>(false);

  Timer? _timer;

  static final MaterialShapeBorder _idle = MaterialShapeBorder(
    shape: MaterialShapes.circle,
  );
  static final MaterialShapeBorder _done = MaterialShapeBorder(
    shape: MaterialShapes.cookie9Sided,
  );

  // how far the two lines travel as they swap
  static const double _travel = 16;

  @override
  void dispose() {
    _timer?.cancel();
    _copied.dispose();
    _pressed.dispose();
    super.dispose();
  }

  void _copy() {
    Clipboard.setData(
      ClipboardData(text: AppValues.makerEmail),
    );
    HapticsHelper.success();

    // says so in place for a moment, then the address is back
    _copied.value = true;
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 1600), () {
      _copied.value = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);

    final TextStyle style = GoogleFonts.googleSansCode(
      textStyle: tt.bodyLarge,
      fontWeight: .w500,
    );

    return Listener(
      onPointerDown: (_) {
        _pressed.value = true;
      },
      onPointerUp: (_) {
        _pressed.value = false;
      },
      onPointerCancel: (_) {
        _pressed.value = false;
      },
      child: ValueListenableBuilder<bool>(
        valueListenable: _pressed,
        builder: (context, pressed, child) {
          // gives under the finger and bounces back on release
          return SingleMotionBuilder(
            motion: const MaterialSpringMotion.expressiveSpatialFast(),
            value: pressed ? 1 : 0,
            active: !reduceMotion,
            builder: (context, press, child) {
              return Transform.scale(
                scale: 1 - 0.03 * press,
                child: child,
              );
            },
            child: child,
          );
        },
        child: Material(
          color: cs.surfaceContainerLowest,
          shape: RoundedRectangleBorder(
            borderRadius: widget.borderRadius,
          ),
          clipBehavior: .antiAlias,
          child: InkWell(
            onTap: _copy,
            child: Padding(
              padding: const .fromLTRB(20, 12, 12, 12),
              child: ValueListenableBuilder<bool>(
                valueListenable: _copied,
                builder: (context, copied, _) {
                  // colour and opacity ride a spring that never overshoots
                  return SingleMotionBuilder(
                    motion: const MaterialSpringMotion.expressiveEffectsFast(),
                    value: copied ? 1 : 0,
                    active: !reduceMotion,
                    builder: (context, effect, _) {
                      final double fade = effect.clamp(0.0, 1.0);

                      // position, scale and shape ride one that does
                      return SingleMotionBuilder(
                        motion:
                            const MaterialSpringMotion.expressiveSpatialFast(),
                        value: copied ? 1 : 0,
                        active: !reduceMotion,
                        builder: (context, move, _) {
                          return Row(
                            children: [
                              Expanded(
                                child: Stack(
                                  alignment: .centerLeft,
                                  children: [
                                    Opacity(
                                      opacity: 1 - fade,
                                      child: Transform.translate(
                                        offset: Offset(0, -move * _travel),
                                        child: Text(
                                          AppValues.makerEmail,
                                          maxLines: 1,
                                          overflow: .ellipsis,
                                          style: style.copyWith(
                                            color: cs.onSurface,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Opacity(
                                      opacity: fade,
                                      child: Transform.translate(
                                        offset: Offset(
                                          0,
                                          (1 - move) * _travel,
                                        ),
                                        child: Text(
                                          context.l10n.developerEmailCopied,
                                          maxLines: 1,
                                          overflow: .ellipsis,
                                          style: style.copyWith(
                                            color: cs.primary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              12.gap,
                              Transform.rotate(
                                angle: move * math.pi / 9,
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  alignment: .center,
                                  decoration: ShapeDecoration(
                                    color: Color.lerp(
                                      cs.secondaryContainer,
                                      cs.primary,
                                      fade,
                                    ),
                                    shape:
                                        _idle.lerpTo(
                                          _done,
                                          move.clamp(0.0, 1.0),
                                        ) ??
                                        _idle,
                                  ),
                                  child: Transform.rotate(
                                    // icons stay upright while the shape turns
                                    angle: -move * math.pi / 9,
                                    child: Stack(
                                      alignment: .center,
                                      children: [
                                        Opacity(
                                          opacity: 1 - fade,
                                          child: Transform.scale(
                                            scale: math.max(0, 1 - move),
                                            child: Icon(
                                              Icons.copy_rounded,
                                              size: 18,
                                              color: cs.onSecondaryContainer,
                                            ),
                                          ),
                                        ),
                                        Opacity(
                                          opacity: fade,
                                          child: Transform.scale(
                                            scale: math.max(0, move),
                                            child: Icon(
                                              Icons.check_rounded,
                                              size: 20,
                                              color: cs.onPrimary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
