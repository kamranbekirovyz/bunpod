import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegionsCubit extends Cubit<List<Region>> {
  RegionsCubit() : super([]) {
    search('');
  }

  Region get selected {
    return Region.of(locator<PreferencesLocalData>().exploreRegion) ??
        Region.device;
  }

  void search(String text) {
    final String query = text.trim().toLowerCase();
    final AppLocalizations strings = l10n;

    // generated names come already sorted for their language
    final Iterable<String>? sorted =
        exploreRegionNames[strings.localeName]?.keys;

    // selected one is first, then phone's
    final Set<Region> regions = {
      selected,
      Region.device,
      if (sorted != null)
        for (final String code in sorted) ?Region.of(code),
      ...exploreRegions,
    };

    emit(
      regions.where((region) {
        // english too, since many type the name they know
        return region.label(strings).toLowerCase().contains(query) ||
            region.name.toLowerCase().contains(query);
      }).toList(),
    );
  }

  Future<void> save(Region region) async {
    await locator<PreferencesLocalData>().cacheExploreRegion(region.code);

    search('');
  }
}
