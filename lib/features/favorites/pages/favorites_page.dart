import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: _AppBar(),
      body: _Body(),
    );
  }
}

class _AppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AppBar();

  @override
  Size get preferredSize {
    return const Size.fromHeight(kToolbarHeight);
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const StyledBackButton(),
      title: Text(context.l10n.favoritesTitle),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body();

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  @override
  void initState() {
    super.initState();
    locator<FavoritesCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, List<Episode>?>(
      bloc: locator<FavoritesCubit>(),
      builder: (context, episodes) {
        if (episodes == null) {
          return Center(child: LoadingIndicator());
        }

        if (episodes.isEmpty) {
          return const Center(child: FavoritesEmpty());
        }

        return ListView.separated(
          padding: .fromLTRB(16, 8, 16, 32 + BottomPadding.of(context)),
          itemCount: episodes.length,
          separatorBuilder: (_, _) {
            return 8.gap;
          },
          itemBuilder: (context, index) {
            final Episode episode = episodes[index];

            return FeedEpisodeCard(
              key: ValueKey<String>('${episode.feedUrl} ${episode.id}'),
              episode: episode,
            );
          },
        );
      },
    );
  }
}
