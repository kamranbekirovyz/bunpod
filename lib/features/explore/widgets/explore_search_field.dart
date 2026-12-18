import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class ExploreSearchField extends StatelessWidget {
  const ExploreSearchField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onClear,
    required this.hint,
    this.onChanged,
    this.leading,
    this.trailing,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onClear;
  final String hint;
  final ValueChanged<String>? onChanged;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Material(
      color: cs.surfaceContainerHigh,
      shape: const StadiumBorder(),
      clipBehavior: .antiAlias,
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            4.gap,
            leading ??
                SizedBox.square(
                  dimension: 48,
                  child: Icon(
                    Icons.search_rounded,
                    color: cs.onSurface,
                  ),
                ),
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: onChanged,
                textInputAction: .search,
                autocorrect: false,
                cursorColor: cs.primary,
                style: tt.bodyLarge?.copyWith(
                  color: cs.onSurface,
                  height: 1,
                ),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: .none,
                  hintText: hint,
                  hintStyle: tt.bodyLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                    height: 1,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const .only(right: 4),
              child: ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) {
                  final Widget? trailing = this.trailing;

                  if (value.text.isEmpty && trailing != null) return trailing;

                  return _ClearButton(
                    visible: value.text.isNotEmpty,
                    onPressed: onClear,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClearButton extends StatelessWidget {
  const _ClearButton({
    required this.visible,
    required this.onPressed,
  });

  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.expressiveSpatialFast(),
      value: visible ? 1.0 : 0.0,
      active: !MediaQuery.disableAnimationsOf(context),
      builder: (context, t, button) {
        return IgnorePointer(
          ignoring: !visible,
          child: Opacity(
            opacity: t.clamp(0.0, 1.0),
            child: Transform.rotate(
              angle: (1 - t) * -math.pi / 2,
              child: Transform.scale(
                scale: math.max(t, 0),
                child: button,
              ),
            ),
          ),
        );
      },
      child: IconButton(
        onPressed: onPressed,
        tooltip: context.l10n.commonClear,
        icon: Icon(
          Icons.close_rounded,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
