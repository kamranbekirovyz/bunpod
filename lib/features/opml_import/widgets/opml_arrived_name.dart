import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlArrivedName extends StatelessWidget {
  const OpmlArrivedName({super.key, required this.show});

  final Channel? show;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return SizedBox(
      height: 28,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: Text(
          show?.title ?? '',
          key: ValueKey<int?>(show?.id),
          maxLines: 1,
          overflow: .ellipsis,
          textAlign: .center,
          style: tt.titleMedium?.copyWith(
            color: cs.onSurface,
            fontWeight: .w700,
          ),
        ),
      ),
    );
  }
}
