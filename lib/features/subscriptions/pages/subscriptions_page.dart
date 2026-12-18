import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:expressive_refresh_indicator/expressive_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubscriptionsPage extends StatefulWidget {
  const SubscriptionsPage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(
      builder: (_) {
        return const SubscriptionsPage();
      },
    );
  }

  @override
  State<SubscriptionsPage> createState() => _SubscriptionsPageState();
}

class _SubscriptionsPageState extends State<SubscriptionsPage> {
  late final SubscriptionsSnapshotCubit _snapshotCubit;

  @override
  void initState() {
    super.initState();
    _snapshotCubit = SubscriptionsSnapshotCubit(
      locator<SubscriptionsCubit>().state,
    );

    if (_snapshotCubit.state == null) _snapshotCubit.load();
  }

  @override
  void dispose() {
    _snapshotCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const StyledBackButton(),
        title: Text(context.l10n.subscriptionsTitle),
      ),
      body: BlocBuilder<SubscriptionsSnapshotCubit, List<Channel>?>(
        bloc: _snapshotCubit,
        builder: (context, channels) {
          if (channels == null) {
            return Center(child: LoadingIndicator());
          }

          if (channels.isEmpty) {
            return Center(child: Text(context.l10n.subscriptionsEmpty));
          }

          return ExpressiveRefreshIndicator(
            onRefresh: _snapshotCubit.load,
            child: ListView.separated(
              padding: .fromLTRB(16, 8, 16, 32 + BottomPadding.of(context)),
              itemCount: channels.length,
              separatorBuilder: (_, _) => MenuSection.tileGap.gap,
              itemBuilder: (BuildContext context, int index) {
                final Channel channel = channels[index];

                return SubscriptionRow(
                  key: ValueKey<int?>(channel.id),
                  channel: channel,
                  borderRadius: MenuSection.radiusFor(index, channels.length),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
