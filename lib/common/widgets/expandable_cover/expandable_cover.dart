import 'package:bunpod/bunpod.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_hero.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_page.dart';
import 'package:material_ui/material_ui.dart';

class ExpandableCover extends StatelessWidget {
  const ExpandableCover({super.key, required this.art});

  final CoverArt art;

  void _open(BuildContext context) {
    HapticsHelper.medium();

    Navigator.of(context).push(
      CoverArtPage.route(context, art: art),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.commonShowCover,
      child: GestureDetector(
        behavior: .opaque,
        onTap: art.image.isEmpty
            ? null
            : () {
                _open(context);
              },
        child: CoverArtHero(art: art, open: false),
      ),
    );
  }
}
