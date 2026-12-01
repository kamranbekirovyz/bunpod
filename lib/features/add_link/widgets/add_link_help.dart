import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class AddLinkHelp extends StatelessWidget {
  const AddLinkHelp({super.key});

  static const List<(IconData, String, String)> _tips = [
    (
      Icons.volunteer_activism_rounded,
      'Paid or members only show',
      'Look for “RSS link” where you pay for it, like Patreon.',
    ),
    (
      Icons.language_rounded,
      'Show’s own website',
      'Look for an “RSS” button. Website link often works too.',
    ),
    (
      Icons.lock_rounded,
      'Keep private links to yourself',
      'They stay on this phone and are left out of exports.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return MenuSection(
      label: 'Where do I find it?',
      children: [
        for (final (IconData icon, String title, String text) in _tips)
          AddLinkHelpTile(
            icon: icon,
            title: title,
            text: text,
          ),
      ],
    );
  }
}
