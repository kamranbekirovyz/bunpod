import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';
import 'package:url_launcher/url_launcher.dart';

// One person on the People tab. It springs in, later cards a beat after
// earlier ones, and squeezes while pressed as its photo changes shape.
class PlayerPersonCard extends StatefulWidget {
  const PlayerPersonCard({
    super.key,
    required this.person,
    required this.index,
    required this.wide,
    required this.scheme,
  });

  final Person person;
  final int index;
  final bool wide;
  final ColorScheme scheme;

  @override
  State<PlayerPersonCard> createState() => _PlayerPersonCardState();
}

class _PlayerPersonCardState extends State<PlayerPersonCard> {
  final ValueNotifier<bool> _pressed = ValueNotifier(false);

  @override
  void dispose() {
    _pressed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = widget.scheme;
    final Person person = widget.person;
    final bool still = MediaQuery.disableAnimationsOf(context);
    final Uri? link = Uri.tryParse(person.url ?? '');
    final bool linked = link != null && link.hasScheme && link.host.isNotEmpty;

    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.expressiveSpatialDefault().copyWith(
        stiffness: 420 / (1 + widget.index * 0.6),
      ),
      from: 0.0,
      value: 1.0,
      active: !still,
      builder: (context, shown, child) {
        return Opacity(
          opacity: shown.clamp(0.0, 1.0),
          child: Transform.scale(
            scale: 0.85 + 0.15 * shown,
            child: child,
          ),
        );
      },
      child: ValueListenableBuilder<bool>(
        valueListenable: _pressed,
        builder: (context, pressed, _) {
          return SingleMotionBuilder(
            motion: const MaterialSpringMotion.expressiveSpatialFast(),
            value: pressed ? 1.0 : 0.0,
            active: !still,
            builder: (context, press, _) {
              final Widget avatar = PlayerPersonAvatar(
                person: person,
                index: widget.index,
                size: widget.wide ? 104 : 96,
                morph: press,
                scheme: cs,
              );
              final Widget details = PlayerPersonDetails(
                person: person,
                index: widget.index,
                centered: !widget.wide,
                host: linked ? link.host : null,
                scheme: cs,
              );

              return Transform.scale(
                scale: 1 - 0.04 * press,
                child: Material(
                  color: cs.surface,
                  clipBehavior: .antiAlias,
                  shape: RoundedSuperellipseBorder(
                    borderRadius: .circular(28),
                  ),
                  child: InkWell(
                    onHighlightChanged: (down) {
                      _pressed.value = down;
                    },
                    onTap: !linked
                        ? null
                        : () {
                            launchUrl(
                              link,
                              mode: .externalApplication,
                            );

                            HapticsHelper.light();
                          },
                    child: Padding(
                      padding: const .all(16),
                      child: widget.wide
                          ? Row(
                              spacing: 16,
                              children: [
                                avatar,
                                Expanded(child: details),
                              ],
                            )
                          : Column(
                              spacing: 12,
                              children: [avatar, details],
                            ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
