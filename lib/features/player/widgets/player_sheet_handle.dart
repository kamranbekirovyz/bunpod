import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class PlayerSheetHandle extends StatelessWidget {
  const PlayerSheetHandle({
    super.key,
    required this.scheme,
    required this.onTap,
  });

  final ColorScheme scheme;
  final VoidCallback onTap;

  static const double height = 16;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.playerEpisodeDetails,
      child: GestureDetector(
        behavior: .opaque,
        onTap: onTap,
        child: SizedBox(
          height: height,
          child: Align(
            alignment: .bottomCenter,
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: .circular(2),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
