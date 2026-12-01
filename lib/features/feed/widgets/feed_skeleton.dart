import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class FeedSkeleton extends StatelessWidget {
  const FeedSkeleton({super.key});

  static const int _count = 6;

  @override
  Widget build(BuildContext context) {
    return ShimmerScope(
      child: SliverPadding(
        padding: const .fromLTRB(16, 16, 16, 0),
        sliver: SliverMainAxisGroup(
          slivers: [
            const SliverToBoxAdapter(
              child: Align(
                alignment: .centerLeft,
                child: ShimmerPlaceholder(width: 140, height: 30),
              ),
            ),
            12.sliverGap,
            SliverList.separated(
              itemCount: _count,
              separatorBuilder: (_, _) {
                return 8.gap;
              },
              itemBuilder: (context, index) {
                return const ShimmerPlaceholder(
                  height: 96,
                  shape: RoundedRectangleBorder(
                    borderRadius: .all(.circular(24)),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
