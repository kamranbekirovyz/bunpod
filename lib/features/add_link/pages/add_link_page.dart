import 'package:bunpod/bunpod.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AddLinkPage extends StatefulWidget {
  const AddLinkPage({super.key, this.link});

  final String? link;

  @override
  State<AddLinkPage> createState() => _AddLinkPageState();
}

class _AddLinkPageState extends State<AddLinkPage> {
  late final TextEditingController _controller;
  late final AddLinkCubit _cubit;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.link,
    );
    _cubit = AddLinkCubit();

    if (widget.link != null) _add();
  }

  @override
  void dispose() {
    _controller.dispose();
    _cubit.close();
    super.dispose();
  }

  void _add() {
    FocusManager.instance.primaryFocus?.unfocus();
    _cubit.add(_controller.text);
  }

  Future<void> _paste() async {
    final ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
    final String text = data?.text?.trim() ?? '';
    if (!mounted) return;

    if (text.isEmpty) {
      _cubit.fail('Nothing to paste. Copy the RSS link first.');
      return;
    }

    HapticsHelper.selection();
    _controller.text = text;
    _add();
  }

  void _clear() {
    _controller.clear();
    _cubit.reset();
  }

  void _onStateChanged(BuildContext context, ViewState<Channel> state) {
    if (state.isFailed) HapticsHelper.error();
    if (!state.isReady) return;

    final Channel channel = state.requireData;

    HapticsHelper.success();
    locator<SubscriptionsCubit>().load();

    Navigator.of(context)
      ..pop()
      ..push(
        MaterialPageRoute<void>(
          builder: (_) {
            return ChannelPage(
              id: channel.id,
              channel: channel,
              preview: ChannelPreview.fromChannel(channel),
            );
          },
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Scaffold(
      body: BlocConsumer<AddLinkCubit, ViewState<Channel>>(
        bloc: _cubit,
        listener: _onStateChanged,
        builder: (context, state) {
          return Column(
            children: [
              (TopPadding.of(context) + 32).gap,
              Text(
                'Add by link',
                style: GoogleFonts.unbounded(
                  textStyle: tt.titleLarge,
                  fontWeight: .w700,
                  letterSpacing: -0.5,
                ),
              ),
              16.gap,
              Text(
                'Got an RSS link? Paste it here.\n'
                'Works for private shows too.',
                textAlign: .center,
                style: tt.bodyLarge?.copyWith(
                  color: cs.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              Padding(
                padding: const .fromLTRB(16, 32, 16, 0),
                child: Column(
                  children: [
                    AddLinkField(
                      controller: _controller,
                      enabled: !state.isBusy,
                      onChanged: (_) {
                        _cubit.reset();
                      },
                      onSubmitted: _add,
                      onPaste: _paste,
                      onClear: _clear,
                    ),
                    AddLinkError(
                      message: switch (state) {
                        ViewFailed(:final String? error) => error,
                        _ => null,
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  children: [
                    ProgressiveFade(
                      edge: .bottomCenter,
                      inset: BottomPadding.of(context),
                      height: 96,
                      child: ListView(
                        keyboardDismissBehavior: .onDrag,
                        padding: .fromLTRB(
                          16,
                          40,
                          16,
                          136 + BottomPadding.of(context),
                        ),
                        children: [
                          const AddLinkHelp(),
                        ],
                      ),
                    ),
                    AddLinkButton(
                      controller: _controller,
                      busy: state.isBusy,
                      onTap: _add,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
