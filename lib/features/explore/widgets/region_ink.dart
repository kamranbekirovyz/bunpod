import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

class RegionInk extends StatelessWidget {
  const RegionInk({
    super.key,
    required this.child,
  });

  final Widget child;

  static const Duration _duration = Duration(milliseconds: 600);

  static Color of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_InkScope>()!.ink;
  }

  static Color _inkOf(Region region) {
    final double hue = Hct.fromInt(region.color.toARGB32()).hue;

    return Color(Hct.from(hue, 30, 20).toInt());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegionsCubit, List<Region>>(
      bloc: locator<RegionsCubit>(),
      builder: (context, _) {
        final Color ink = _inkOf(locator<RegionsCubit>().selected);

        return TweenAnimationBuilder<Color?>(
          tween: ColorTween(end: ink),
          duration: MediaQuery.maybeDisableAnimationsOf(context) ?? false
              ? .zero
              : _duration,
          curve: Curves.easeInOutCubic,
          builder: (context, color, child) {
            return _InkScope(
              ink: color ?? ink,
              child: child!,
            );
          },
          child: child,
        );
      },
    );
  }
}

class _InkScope extends InheritedWidget {
  const _InkScope({
    required this.ink,
    required super.child,
  });

  final Color ink;

  @override
  bool updateShouldNotify(_InkScope old) {
    return old.ink != ink;
  }
}
