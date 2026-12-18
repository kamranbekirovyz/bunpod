import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreSearchResults extends StatelessWidget {
  const ExploreSearchResults({
    super.key,
    required this.search,
  });

  final ExploreSearch search;

  @override
  Widget build(BuildContext context) {
    if (search.query.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ExploreSearchIdle(),
        ),
      );
    }

    if (FeedLink.isLink(search.query)) {
      return SliverPadding(
        padding: const .all(16),
        sliver: SliverToBoxAdapter(
          child: ExploreLinkCard(
            link: search.query,
          ),
        ),
      );
    }

    if (!search.loading && search.results.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: ExploreMessage(
            icon: Icons.search_off_rounded,
            message: context.l10n.exploreSearchEmpty,
          ),
        ),
      );
    }

    return SliverPadding(
      padding: .fromLTRB(16, 16, 16, 24 + BottomPadding.of(context)),
      sliver: ExploreChartList(
        shows: search.loading ? null : search.results,
        ranked: false,
      ),
    );
  }
}
