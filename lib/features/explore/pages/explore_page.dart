import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  late final ExploreSearchCubit _searchCubit;

  final ValueNotifier<bool> _searching = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _searchCubit = ExploreSearchCubit();
    _searchFocus.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    _searching.dispose();
    _searchCubit.close();
    super.dispose();
  }

  void _onFocusChanged() {
    if (_searchFocus.hasFocus) _searching.value = true;
  }

  void _onQueryChanged(String query) {
    _searchCubit.search(
      query,
      region: locator<RegionsCubit>().selected.code,
    );
  }

  void _clearSearch() {
    _search.clear();
    _onQueryChanged('');
    _searchFocus.requestFocus();
  }

  void _closeSearch() {
    _search.clear();
    _onQueryChanged('');
    _searchFocus.unfocus();
    _searching.value = false;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _searching,
      builder: (context, searching, _) {
        return PopScope<void>(
          // first back closes search
          canPop: !searching,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _closeSearch();
          },
          child: Scaffold(
            extendBodyBehindAppBar: true,
            appBar: ExploreAppBar(
              controller: _search,
              focusNode: _searchFocus,
              onChanged: _onQueryChanged,
              onClear: _clearSearch,
            ),
            body: Stack(
              fit: .expand,
              children: [
                ExcludeSemantics(
                  excluding: searching,
                  child: const ExploreBrowse(),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: searching
                      ? ExploreSearchView(searchCubit: _searchCubit)
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
