import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class ExploreCoverStack extends StatelessWidget {
  const ExploreCoverStack({
    super.key,
    required this.category,
    required this.shows,
    required this.open,
  });

  final Category category;
  final List<ChannelPreview> shows;
  final bool open;

  static const double _height = 96;

  static final Motion _motion =
      const MaterialSpringMotion.expressiveSpatialFast().copyWith(
        stiffness: 300,
      );

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = category.scheme(context);
    final int count = ExploreCoversCubit.countOf(category.id);
    final bool wide = count > 3;

    return ExcludeSemantics(
      child: FittedBox(
        child: SizedBox(
          width: wide ? 252 : 172,
          height: _height,
          child: SingleMotionBuilder(
            motion: _motion,
            value: open ? 1.0 : 0.0,
            active: !MediaQuery.disableAnimationsOf(context),
            builder: (context, t, _) {
              return Stack(
                clipBehavior: .none,
                alignment: .center,
                children: [
                  // last one first, so the first one is on top
                  for (int i = count - 1; i >= 0; i--)
                    Transform.translate(
                      offset: exploreCoverSlots[i].offset * t,
                      child: ExploreFlyingCover(
                        tag: 'explore-cover-${category.id}-$i',
                        slot: exploreCoverSlots[i],
                        angle: exploreCoverSlots[i].angle * t,
                        child: ExploreStackCover(
                          image: shows.elementAtOrNull(i)?.image,
                          size: exploreCoverSlots[i].size,
                          // wide one is drawn bigger, so border looks thicker
                          border: wide ? 2.25 : 3,
                          front: i == 0,
                          scheme: cs,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
