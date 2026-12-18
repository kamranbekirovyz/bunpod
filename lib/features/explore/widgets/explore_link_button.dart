import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreLinkButton extends StatelessWidget {
  const ExploreLinkButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: context.l10n.exploreAddByLink,
      onPressed: () {
        // or keyboard comes back
        FocusManager.instance.primaryFocus?.unfocus();

        Navigator.of(context).push(
          const AddLinkPage().asAdaptiveSheetRoute<void>(),
        );
      },
      icon: const Icon(Icons.add_link_rounded),
    );
  }
}
