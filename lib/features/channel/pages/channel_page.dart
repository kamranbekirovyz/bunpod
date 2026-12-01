import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:expressive_refresh_indicator/expressive_refresh_indicator.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:motor/motor.dart';

const double _kCoverSize = 168;
const double _kSubscribeHeight = 58;

// cover and colors fade together
final Motion _kColorMotion = const MaterialSpringMotion.standardEffectsSlow()
    .copyWith(stiffness: 250);

class ChannelPage extends StatefulWidget {
  const ChannelPage({
    super.key,
    this.id,
    this.appleId,
    this.preview,
    this.channel,
  });

  final int? id;
  final int? appleId;
  final ChannelPreview? preview;
  final Channel? channel;

  @override
  State<ChannelPage> createState() => _ChannelPageState();
}

class _ChannelPageState extends State<ChannelPage> {
  late final ChannelCubit _channelCubit;
  late final ChannelEpisodesCubit _episodesCubit;
  late final ChannelFollowCubit _followCubit;
  late final ChannelSeedCubit _seedCubit;

  bool _entered = false;

  @override
  void initState() {
    super.initState();
    _channelCubit = ChannelCubit();
    _episodesCubit = ChannelEpisodesCubit();
    _followCubit = ChannelFollowCubit(_subscribed);
    _seedCubit = ChannelSeedCubit()
      ..use(locator<ChannelColorsCubit>().state[widget.id])
      ..load(widget.preview?.image);
    _load();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _entered = true);
    });
  }

  @override
  void dispose() {
    _channelCubit.close();
    _episodesCubit.close();
    _followCubit.close();
    _seedCubit.close();
    super.dispose();
  }

  bool? get _subscribed {
    final int? id = widget.id;
    final int? appleId = widget.appleId;

    return locator<SubscriptionsCubit>().state?.any((channel) {
      return id != null && channel.id == id ||
          appleId != null && channel.appleId == appleId;
    });
  }

  Future<void> _load() async {
    await _channelCubit.load(
      id: widget.id,
      appleId: widget.appleId,
      known: widget.channel,
    );

    final Channel? channel = _channelCubit.state;
    final int? id = channel?.id;
    if (!mounted || channel == null || id == null) return;

    _seedCubit
      ..use(locator<ChannelColorsCubit>().state[id])
      ..load(channel.image);
    _saveSeed();

    await Future.wait([
      _followCubit.load(id: id),
      _episodesCubit.load(channel: channel),
    ]);
  }

  void _saveSeed() {
    final int? id = _channelCubit.state?.id;
    final Color? seed = _seedCubit.state.data;

    if (id != null && seed != null) {
      locator<ChannelColorsCubit>().save(id, seed);
    }
  }

  void _toggleFollow() {
    final Channel? channel = _channelCubit.state;

    if (channel != null) _followCubit.toggle(channel);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChannelCubit, Channel?>(
      bloc: _channelCubit,
      builder: (context, channel) {
        return BlocConsumer<ChannelFollowCubit, Follow?>(
          bloc: _followCubit,
          listenWhen: ChannelFollowCubit.succeeded,
          listener: (context, follow) {
            follow?.subscribed == true
                ? HapticsHelper.success()
                : HapticsHelper.light();
            locator<SubscriptionsCubit>().load();
          },
          builder: (context, follow) {
            return BlocConsumer<ChannelSeedCubit, ViewState<Color>>(
              bloc: _seedCubit,
              listener: (context, seed) {
                _saveSeed();
              },
              builder: (context, seed) {
                final ColorScheme gray = Channel.schemeFrom(
                  context,
                  ChannelColors.fallback,
                );
                final ColorScheme color = Channel.schemeFrom(
                  context,
                  seed.data ?? ChannelColors.fallback,
                );

                return SingleMotionBuilder(
                  motion: _kColorMotion,
                  value: seed.isReady ? 1.0 : 0.0,
                  active: !MediaQuery.disableAnimationsOf(context),
                  builder: (context, t, _) {
                    return _ChannelView(
                      channel: channel,
                      preview: widget.preview,
                      scheme: ColorScheme.lerp(
                        gray,
                        color,
                        t.clamp(0.0, 1.0),
                      ),
                      // failed one still shows colored cover
                      grayCover: !seed.isReady && !seed.isFailed,
                      subscribed: follow?.subscribed,
                      entered: _entered,
                      episodesCubit: _episodesCubit,
                      onRefresh: _load,
                      onSubscribe: _toggleFollow,
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

class _ChannelView extends StatelessWidget {
  const _ChannelView({
    required this.channel,
    required this.preview,
    required this.scheme,
    required this.grayCover,
    required this.subscribed,
    required this.entered,
    required this.episodesCubit,
    required this.onRefresh,
    required this.onSubscribe,
  });

  final Channel? channel;
  final ChannelPreview? preview;
  final ColorScheme scheme;
  final bool grayCover;
  final bool? subscribed;
  final bool entered;
  final ChannelEpisodesCubit episodesCubit;
  final Future<void> Function() onRefresh;
  final VoidCallback onSubscribe;

  @override
  Widget build(BuildContext context) {
    // preview first, or cover changes after load
    final String image = preview?.image ?? channel?.image ?? '';
    final ColorScheme cs = scheme;
    final TextTheme tt = Theme.of(context).textTheme;

    final String title = channel?.title ?? preview?.title ?? '';
    final String author = channel?.author ?? preview?.author ?? '';
    final String description = (channel?.description ?? '')
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .trim();

    // The header collapses from a full hero down to a plain back-button bar, so
    // measure the channel name to know exactly how tall the expanded state is.
    final double topPad = MediaQuery.paddingOf(context).top;
    final double maxW = MediaQuery.sizeOf(context).width - 48;
    final TextStyle hostStyle = (tt.labelMedium ?? const TextStyle()).copyWith(
      fontWeight: FontWeight.w700,
      letterSpacing: 0.8,
    );
    final TextPainter hostPainter = TextPainter(
      text: TextSpan(text: author.toUpperCase(), style: hostStyle),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: maxW);

    final TextStyle nameStyle = (tt.displaySmall ?? const TextStyle()).copyWith(
      fontWeight: FontWeight.w800,
      height: 1.05,
    );
    final TextPainter namePainter = TextPainter(
      text: TextSpan(text: title, style: nameStyle),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxW);

    final double minExtent = topPad + kToolbarHeight;
    final double maxExtent =
        minExtent +
        8 +
        _kCoverSize +
        20 +
        hostPainter.height +
        8 +
        namePainter.height +
        24 +
        _kSubscribeHeight;

    return Scaffold(
      backgroundColor: cs.surface,
      body: ExpressiveRefreshIndicator(
        onRefresh: onRefresh,
        color: cs.onPrimaryContainer,
        backgroundColor: cs.primaryContainer,
        edgeOffset: topPad + kToolbarHeight,
        child: LoadMoreListener(
          onLoadMore: episodesCubit.loadMore,
          child: CustomScrollView(
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: _ChannelHeaderDelegate(
                  title: title,
                  author: author,
                  image: image,
                  scheme: cs,
                  grayCover: grayCover,
                  topPad: topPad,
                  minExtentValue: minExtent,
                  maxExtentValue: maxExtent,
                  entered: entered,
                  subscribed: subscribed,
                  onSubscribe: onSubscribe,
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (description.isNotEmpty) ...[
                        ExpandableText(
                          text: description,
                          scheme: cs,
                          style: tt.bodyMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              BlocBuilder<ChannelEpisodesCubit, Paged<Episode>>(
                bloc: episodesCubit,
                builder: (context, episodes) {
                  if (episodes.firstLoad) {
                    return const _EpisodesLoader();
                  }

                  final List<FeedDateGroup> groups = FeedDateGroup.group(
                    episodes.items,
                  );

                  return SliverMainAxisGroup(
                    slivers: [
                      for (final (int i, FeedDateGroup group) in groups.indexed)
                        FeedDateGroupSliver(
                          key: ValueKey<String>(group.label),
                          group: group,
                          first: i == 0,
                          fromChannel: true,
                          coverSource: .episode,
                        ),
                      if (episodes.loadingMore)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const .symmetric(vertical: 16),
                            child: Center(
                              child: LoadingIndicator(),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              SliverToBoxAdapter(
                child: 32.gap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EpisodesLoader extends StatelessWidget {
  const _EpisodesLoader();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const .only(top: 48),
        child: Center(
          child: LoadingIndicator(),
        ),
      ),
    );
  }
}

/// Collapsing channel header. The back button is pinned at the top at all times;
/// everything else (cover, host, name, subscribe) parallaxes upward and fades as
/// the user scrolls, while a compact channel name crossfades into the bar.
class _ChannelHeaderDelegate extends SliverPersistentHeaderDelegate {
  _ChannelHeaderDelegate({
    required this.title,
    required this.author,
    required this.image,
    required this.scheme,
    required this.grayCover,
    required this.topPad,
    required this.minExtentValue,
    required this.maxExtentValue,
    required this.entered,
    required this.subscribed,
    required this.onSubscribe,
  });

  final String title;
  final String author;
  final String image;
  final ColorScheme scheme;
  final bool grayCover;
  final double topPad;
  final double minExtentValue;
  final double maxExtentValue;
  final bool entered;
  final bool? subscribed;
  final VoidCallback onSubscribe;

  @override
  double get minExtent => minExtentValue;

  @override
  double get maxExtent => maxExtentValue;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    final ColorScheme cs = scheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final double range = maxExtentValue - minExtentValue;
    final double t = range <= 0 ? 1 : (shrinkOffset / range).clamp(0.0, 1.0);

    // Hero fades out a touch before fully collapsed so it's gone by the time the
    // compact title takes over.
    final double heroOpacity = (1 - t * 1.25).clamp(0.0, 1.0);
    final double barTitleOpacity = ((t - 0.45) / 0.55).clamp(0.0, 1.0);

    return ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: cs.surface),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: heroOpacity,
              child: Transform.translate(
                offset: Offset(0, -shrinkOffset * 0.4),
                child: IgnorePointer(
                  ignoring: t > 0.5,
                  child: _hero(context, cs, tt),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: kToolbarHeight,
                child: Row(
                  children: [
                    StyledBackButton(color: cs.onSurface),
                    Expanded(
                      child: Opacity(
                        opacity: barTitleOpacity,
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.titleMedium?.copyWith(
                            color: cs.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hero(BuildContext context, ColorScheme cs, TextTheme tt) {
    return Column(
      children: [
        // Reserve the pinned bar's space so the cover sits below the back button.
        SizedBox(
          height: topPad + kToolbarHeight,
        ),
        8.gap,
        SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialSlow(),
          value: entered ? 1.0 : 0.0,
          builder: (context, t, child) {
            final double tc = t.clamp(0.0, 1.0);
            return Opacity(
              opacity: tc,
              child: Transform.scale(
                scale: 0.8 + 0.2 * t,
                child: child,
              ),
            );
          },
          child: ClipPath(
            clipper: ShapeBorderClipper(
              shape: MaterialShapeBorder(
                shape: ShapeValues.cover,
              ),
            ),
            child: SizedBox(
              width: _kCoverSize,
              height: _kCoverSize,
              child: GrayscaleFade(
                gray: grayCover,
                motion: _kColorMotion,
                child: _Cover(
                  image: image,
                  scheme: cs,
                ),
              ),
            ),
          ),
        ),
        20.gap,
        Padding(
          padding: const .symmetric(horizontal: 24),
          child: Text(
            author.toUpperCase(),
            textAlign: .center,
            maxLines: 1,
            overflow: .ellipsis,
            style: tt.labelMedium?.copyWith(
              color: cs.onSurfaceVariant,
              fontWeight: .w700,
              letterSpacing: 0.8,
            ),
          ),
        ),
        8.gap,
        Padding(
          padding: const .symmetric(horizontal: 24),
          child: Text(
            title,
            textAlign: .center,
            style: tt.displaySmall?.copyWith(
              color: cs.primary,
              fontWeight: .w800,
              height: 1.05,
            ),
          ),
        ),
        24.gap,
        Padding(
          padding: const .symmetric(horizontal: 20),
          child: _SubscribeButton(
            subscribed: subscribed,
            scheme: cs,
            onTap: onSubscribe,
          ),
        ),
      ],
    );
  }

  @override
  bool shouldRebuild(covariant _ChannelHeaderDelegate old) {
    return old.title != title ||
        old.author != author ||
        old.image != image ||
        old.scheme != scheme ||
        old.grayCover != grayCover ||
        old.topPad != topPad ||
        old.minExtentValue != minExtentValue ||
        old.maxExtentValue != maxExtentValue ||
        old.entered != entered ||
        old.subscribed != subscribed;
  }
}

class _Cover extends StatelessWidget {
  const _Cover({
    required this.image,
    required this.scheme,
  });

  final String image;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final Widget glyph = Icon(
      Icons.podcasts_rounded,
      color: scheme.onPrimaryContainer,
      size: 48,
    );
    return SmoothImage(
      url: image,
      placeholderColor: scheme.primaryContainer,
      placeholderChild: glyph,
      errorChild: glyph,
    );
  }
}

/// Full-width expressive subscribe toggle. Not subscribed is the loud primary
/// call-to-action; subscribed settles into a calm tonal pill, and the corners
/// morph squarer as it flips. A spring drives the colour/shape, plus a
/// press-scale for tactility.
class _SubscribeButton extends StatefulWidget {
  const _SubscribeButton({
    required this.subscribed,
    required this.scheme,
    required this.onTap,
  });

  final bool? subscribed;
  final ColorScheme scheme;
  final VoidCallback onTap;

  @override
  State<_SubscribeButton> createState() => _SubscribeButtonState();
}

class _SubscribeButtonState extends State<_SubscribeButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = widget.scheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return GestureDetector(
      onTapDown: (_) {
        setState(() {
          _pressed = true;
        });
      },
      onTapCancel: () {
        setState(() {
          _pressed = false;
        });
      },
      onTapUp: (_) {
        setState(() {
          _pressed = false;
        });

        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialFast(),
          value: widget.subscribed == true ? 1.0 : 0.0,
          builder: (context, t, _) {
            final double tc = t.clamp(0.0, 1.0);
            final Color bg = Color.lerp(
              cs.primary,
              cs.surfaceContainerHigh,
              tc,
            )!;
            final Color fg = Color.lerp(cs.onPrimary, cs.onSurface, tc)!;
            final double radius = 30 - 12 * tc;

            return Container(
              height: _kSubscribeHeight,
              width: double.infinity,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: .circular(radius < 0 ? 0 : radius),
              ),
              child: Row(
                mainAxisAlignment: .center,
                children: [
                  Icon(
                    widget.subscribed == true
                        ? Icons.check_rounded
                        : Icons.add_rounded,
                    size: 22,
                    color: fg,
                  ),
                  10.gap,
                  Text(
                    widget.subscribed == true ? 'Subscribed' : 'Subscribe',
                    style: tt.titleMedium?.copyWith(
                      color: fg,
                      fontWeight: .w700,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
