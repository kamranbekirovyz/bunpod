import 'package:bunpod/bunpod.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

/// Drives the feed header from the visible list's scroll. The first [total]
/// pushes the pill out of the top, and past it the pill docks at the bottom.
class FeedHeaderController {
  FeedHeaderController({required this.tabController});

  final TabController tabController;

  final ValueNotifier<double> shrink = ValueNotifier<double>(0);

  final Map<int, ScrollController> _scrolls = {};

  static const double tabsHeight = 64;
  static const double pillHeight = FeedNowPlayingCard.height;
  static const EdgeInsets cardPadding = EdgeInsets.fromLTRB(16, 24, 16, 16);

  double get headerMax => total + tabsHeight;

  /// Scroll spent pushing the pill out of the top.
  double get total => pillHeight + cardPadding.vertical;

  double get pushed => (shrink.value / total).clamp(0.0, 1.0);

  bool get docked => shrink.value >= total;

  ScrollController scrollFor(int index) {
    return _scrolls.putIfAbsent(index, () {
      final ScrollController controller = ScrollController();

      controller.addListener(() {
        if (index != tabController.index) return;

        shrink.value = controller.offset.clamp(0.0, total);
      });

      return controller;
    });
  }

  Drag? _drag;

  void dragStart(DragStartDetails details) {
    final ScrollController controller = scrollFor(tabController.index);
    if (!controller.hasClients) return;

    _drag = controller.position.drag(details, () => _drag = null);
  }

  void dragUpdate(DragUpdateDetails details) => _drag?.update(details);

  void dragEnd(DragEndDetails details) => _drag?.end(details);

  void dragCancel() => _drag?.cancel();

  /// Matches a newly selected list to the current header.
  void sync() {
    final ScrollController controller = scrollFor(tabController.index);
    if (!controller.hasClients) return;

    if (controller.offset < total) {
      controller.jumpTo(shrink.value);
    } else {
      shrink.value = total;
    }
  }

  /// Settles a half pushed pill at the nearer end.
  void snap({required bool reduceMotion}) {
    final ScrollController controller = scrollFor(tabController.index);
    if (!controller.hasClients) return;

    final double offset = controller.offset;
    if (offset <= 0 || offset >= total) return;

    final double target = offset < total / 2 ? 0 : total;

    Future<void>.microtask(() {
      if (!controller.hasClients) return;

      if (reduceMotion) {
        controller.jumpTo(target);
        return;
      }

      controller.animateTo(
        target,
        duration: const Duration(milliseconds: 350),
        curve: Curves.fastEaseInToSlowEaseOut,
      );
    });
  }

  void dispose() {
    for (final ScrollController controller in _scrolls.values) {
      controller.dispose();
    }
    shrink.dispose();
  }
}
