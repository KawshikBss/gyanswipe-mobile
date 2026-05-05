import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/widgets/content_card.dart';
import 'package:gyanswipe_mobile/features/feed/providers/feed_provider.dart';

class FeedsScreen extends ConsumerStatefulWidget {
  const FeedsScreen({super.key});

  @override
  ConsumerState<FeedsScreen> createState() => _FeedsScreenState();
}

class _FeedsScreenState extends ConsumerState<FeedsScreen> {
  final controller = ScrollController();
  double _scrollOffset = 0.0;
  static const double _cardHeightEstimate = 320;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(feedProvider.notifier).fetchInitial();
    });

    controller.addListener(() {
      if (!mounted) return;

      if (controller.position.pixels >=
          controller.position.maxScrollExtent - 200) {
        ref.read(feedProvider.notifier).fetchMore();
      }

      setState(() {
        _scrollOffset = controller.hasClients ? controller.offset : 0.0;
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedProvider);

    if (state.isLoading && state.data.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (state.error != null) {
      return Center(child: Text(state.error!));
    }

    final screenHeight = MediaQuery.of(context).size.height;
    final screenCenter = screenHeight * 0.45;

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(feedProvider.notifier).refresh();
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF212121), Colors.deepOrangeAccent],
          ),
        ),
        child: ListView.builder(
          controller: controller,
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: state.data.length + 1,
          itemBuilder: (context, index) {
            // 🧱 Show posts
            if (index < state.data.length) {
              final item = state.data[index];
              final cardOffset = (index * _cardHeightEstimate) - _scrollOffset;
              final cardCenter = cardOffset + (_cardHeightEstimate / 2);
              final distanceToCenter = (cardCenter - screenCenter).abs();
              final visibleRatio =
                  (1 -
                          (distanceToCenter /
                              (screenCenter + _cardHeightEstimate / 2)))
                      .clamp(0.0, 1.0);
              final scale = 0.92 + (visibleRatio * 0.08);
              final opacity = 0.45 + (visibleRatio * 0.55);

              return Opacity(
                opacity: opacity,
                child: Transform.scale(
                  scale: scale,
                  alignment: Alignment.topCenter,
                  child: ContentCard(content: item),
                ),
              );
            }

            // 🔄 Bottom loader
            if (state.hasMore) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
