import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ChannelSeedCubit extends Cubit<ViewState<Color>> {
  ChannelSeedCubit() : super(const ViewIdle());

  void use(Color? saved) {
    if (saved == null || state.isReady) return;

    emit(ViewReady(saved));
  }

  Future<void> load(String? image) async {
    if (state.isBusy || state.isReady) return;
    if (image == null || image.isEmpty) return;

    emit(const ViewBusy());

    final ViewState<Color> result = await ViewState.guard(() {
      return seedColorFromImage(image);
    });

    // page may be closed, or saved color came first
    if (!isClosed && !state.isReady) emit(result);
  }
}
