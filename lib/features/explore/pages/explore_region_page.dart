import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ExploreRegionPage extends StatefulWidget {
  const ExploreRegionPage({super.key});

  @override
  State<ExploreRegionPage> createState() => _ExploreRegionPageState();
}

class _ExploreRegionPageState extends State<ExploreRegionPage> {
  final TextEditingController _search = TextEditingController();
  final FocusNode _searchFocus = FocusNode();

  void _clearSearch() {
    _search.clear();
    locator<RegionsCubit>().search('');
  }

  void _pick(Region region) {
    HapticsHelper.selection();

    locator<RegionsCubit>().save(region);

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _search.dispose();
    _searchFocus.dispose();
    // next open shows all
    locator<RegionsCubit>().search('');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;

    return Scaffold(
      body: Column(
        children: [
          (TopPadding.of(context) + 24).gap,
          Text(
            'Region',
            style: GoogleFonts.unbounded(
              textStyle: tt.titleLarge,
              fontWeight: .w700,
              letterSpacing: -0.5,
            ),
          ),
          Padding(
            padding: const .all(16),
            child: ExploreSearchField(
              controller: _search,
              focusNode: _searchFocus,
              hint: 'Search countries',
              onChanged: locator<RegionsCubit>().search,
              onClear: _clearSearch,
            ),
          ),
          Expanded(
            child: BlocBuilder<RegionsCubit, List<Region>>(
              bloc: locator<RegionsCubit>(),
              builder: (context, regions) {
                if (regions.isEmpty) {
                  return const Center(
                    child: ExploreMessage(
                      icon: Icons.search_off_rounded,
                      message: 'No country matches that.',
                    ),
                  );
                }

                return ExploreRegionList(
                  regions: regions,
                  selected: locator<RegionsCubit>().selected,
                  onPick: _pick,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
