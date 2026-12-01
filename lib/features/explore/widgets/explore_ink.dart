import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreInk extends StatelessWidget {
  const ExploreInk({
    super.key,
    required this.padding,
    required this.child,
  });

  final EdgeInsets padding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = exploreTopCharts.scheme(context);
    final double screenHeight = MediaQuery.sizeOf(context).height;

    return Stack(
      clipBehavior: .none,
      children: [
        // or white shows on pull down
        Positioned(
          top: -screenHeight,
          left: 0,
          right: 0,
          // one pixel over, or thin line shows
          height: screenHeight + 1,
          child: ColoredBox(color: cs.primaryContainer),
        ),
        Container(
          padding: padding,
          decoration: BoxDecoration(
            color: cs.primaryContainer,
            borderRadius: const .vertical(
              bottom: .circular(52),
            ),
          ),
          child: child,
        ),
      ],
    );
  }
}
