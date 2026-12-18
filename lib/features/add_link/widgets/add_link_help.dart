import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class AddLinkHelp extends StatelessWidget {
  const AddLinkHelp({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;

    return MenuSection(
      label: l10n.addLinkHelpTitle,
      children: [
        AddLinkHelpTile(
          icon: Icons.volunteer_activism_rounded,
          title: l10n.addLinkHelpPaidTitle,
          text: l10n.addLinkHelpPaidText,
        ),
        AddLinkHelpTile(
          icon: Icons.language_rounded,
          title: l10n.addLinkHelpWebsiteTitle,
          text: l10n.addLinkHelpWebsiteText,
        ),
        AddLinkHelpTile(
          icon: Icons.lock_rounded,
          title: l10n.addLinkHelpPrivateTitle,
          text: l10n.addLinkHelpPrivateText,
        ),
      ],
    );
  }
}
