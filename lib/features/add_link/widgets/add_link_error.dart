import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class AddLinkError extends StatelessWidget {
  const AddLinkError({super.key, required this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final String? message = this.message;

    return AnimatedSize(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 200),
      alignment: .topCenter,
      curve: Curves.easeOutCubic,
      child: message == null
          ? const SizedBox(width: double.infinity)
          : Semantics(
              liveRegion: true,
              child: Padding(
                padding: const .fromLTRB(20, 12, 20, 0),
                child: Row(
                  crossAxisAlignment: .start,
                  children: [
                    Icon(Icons.error_rounded, size: 20, color: cs.error),
                    8.gap,
                    Expanded(
                      child: Text(
                        message,
                        style: tt.bodyMedium?.copyWith(color: cs.error),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
