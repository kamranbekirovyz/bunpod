import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreRegionCubit extends Cubit<Region> {
  ExploreRegionCubit()
    : super(
        Region.of(locator<PreferencesLocalData>().exploreRegion) ??
            Region.device,
      );

  Future<void> pick(Region region) async {
    emit(region);

    await locator<PreferencesLocalData>().cacheExploreRegion(region.code);
  }
}
