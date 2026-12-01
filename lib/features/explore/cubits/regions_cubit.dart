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

    // selected one is first, then phone's
    final Set<Region> regions = {
      selected,
      Region.device,
      ...exploreRegions,
    };

    emit(
      regions.where((region) {
        return region.name.toLowerCase().contains(query);
      }).toList(),
    );
  }

  Future<void> save(Region region) async {
    await locator<PreferencesLocalData>().cacheExploreRegion(region.code);

    search('');
  }
}
