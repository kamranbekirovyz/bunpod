import 'package:bunpod/bunpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class FeedSyncTitle extends StatelessWidget {
  const FeedSyncTitle({
    super.key,
    required this.syncing,
    required this.progress,
  });

  final bool syncing;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.onSurface;

    final Widget text = Text(
      syncing ? context.l10n.feedRefreshing : AppValues.title,
      maxLines: 1,
      softWrap: false,
      overflow: .fade,
      style: GoogleFonts.unbounded(
        fontSize: 27,
        height: 1.3,
        fontWeight: .w800,
        letterSpacing: -0.8,
        color: color,
      ),
    );

    if (!syncing) return text;

    // the word fills up like a glass as feeds come in
    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.standardSpatialSlow(),
      value: progress,
      active: !MediaQuery.disableAnimationsOf(context),
      builder: (context, value, child) {
        final double filled = value.clamp(0.0, 1.0);

        return ShaderMask(
          blendMode: .srcIn,
          shaderCallback: (bounds) {
            return LinearGradient(
              begin: AlignmentDirectional.centerStart,
              end: AlignmentDirectional.centerEnd,
              colors: [
                color,
                color,
                color.withValues(alpha: 0.3),
                color.withValues(alpha: 0.3),
              ],
              // soft edge, so it reads as a wave and not a cut
              stops: [0, filled, (filled + 0.12).clamp(0.0, 1.0), 1],
            ).createShader(bounds, textDirection: Directionality.of(context));
          },
          child: child,
        );
      },
      child: text,
    );
  }
}
