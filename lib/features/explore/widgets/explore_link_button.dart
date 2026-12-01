import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreLinkButton extends StatelessWidget {
  const ExploreLinkButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Add by link',
      onPressed: () {
        ComingSoon.show(context);
      },
      icon: const Icon(Icons.add_link_rounded),
    );
  }
}
