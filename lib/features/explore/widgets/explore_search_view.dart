import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ExploreSearchView extends StatelessWidget {
  const ExploreSearchView({super.key, required this.searchCubit});

  final ExploreSearchCubit searchCubit;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: CustomScrollView(
        // browse is under it and already primary
        primary: false,
        keyboardDismissBehavior: .onDrag,
        slivers: [
          SliverPadding(
            padding: .only(top: MediaQuery.paddingOf(context).top),
            sliver: BlocBuilder<ExploreSearchCubit, ExploreSearch>(
              bloc: searchCubit,
              builder: (context, search) {
                return ExploreSearchResults(search: search);
              },
            ),
          ),
        ],
      ),
    );
  }
}
