import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class OpmlImportPage extends StatelessWidget {
  const OpmlImportPage({super.key});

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
    // sheets close, pages go back
    final bool sheet = ModalRoute.of(context) is PopupRoute;

    return AppBar(
      leading: sheet
          ? const Center(
              child: CloseButton(),
            )
          : const StyledBackButton(),
    );
  }
}

class _Body extends StatefulWidget {
  const _Body();

  @override
  State<_Body> createState() => _BodyState();
}

class _BodyState extends State<_Body> {
  late final OpmlImportCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = OpmlImportCubit();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _onStateChanged(BuildContext context, ViewState<OpmlImport> state) {
    final OpmlImport? import = state.data;
    if (import == null) return;

    if (import.moving) {
      if (import.arrived.isNotEmpty) HapticsHelper.selection();
      return;
    }

    import.arrived.isEmpty ? HapticsHelper.error() : HapticsHelper.success();
    locator<SubscriptionsCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OpmlImportCubit, ViewState<OpmlImport>>(
      bloc: _cubit,
      listener: _onStateChanged,
      builder: (context, state) {
        final OpmlImport? import = state.data;

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: switch (state) {
            ViewReady() when import != null && import.moving => OpmlMovingView(
              import: import,
            ),
            ViewReady() when import != null => OpmlImportReadyView(
              result: import,
              onPick: _cubit.pickAndImport,
              onRetry: _cubit.retry,
            ),
            ViewFailed() => OpmlImportFailedView(
              onPick: _cubit.pickAndImport,
            ),
            _ => OpmlImportIdleView(
              onPick: _cubit.pickAndImport,
              onTest: () {
                _cubit.import(opmlTestFile);
              },
            ),
          },
        );
      },
    );
  }
}
