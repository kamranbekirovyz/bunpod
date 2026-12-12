import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class PlayerPersonAvatar extends StatelessWidget {
  const PlayerPersonAvatar({
    super.key,
    required this.person,
    required this.scheme,
  });

  final Person person;
  final ColorScheme scheme;

  static const double size = 48;

  @override
  Widget build(BuildContext context) {
    final String name = (person.name ?? '').trim();
    final String? image = person.image;

    final Widget initial = Center(
      child: Text(
        name.isEmpty ? '?' : name.characters.first.toUpperCase(),
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: scheme.onSecondaryContainer,
          fontWeight: .w700,
        ),
      ),
    );

    return ClipOval(
      child: SizedBox.square(
        dimension: size,
        child: image == null || image.isEmpty
            ? ColoredBox(
                color: scheme.secondaryContainer,
                child: initial,
              )
            : SmoothImage(
                url: image,
                width: size,
                height: size,
                placeholderColor: scheme.secondaryContainer,
                errorChild: initial,
              ),
      ),
    );
  }
}
