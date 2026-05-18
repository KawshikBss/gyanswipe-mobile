import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/widgets/categories_list.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/widgets/content_card.dart';
import 'package:gyanswipe_mobile/features/feed/providers/feed_provider.dart';

class FeedsScreen extends ConsumerStatefulWidget {
  const FeedsScreen({super.key});

  @override
  ConsumerState<FeedsScreen> createState() => _FeedsScreenState();
}

class _FeedsScreenState extends ConsumerState<FeedsScreen> {
  final controller = ScrollController();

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
      return RefreshIndicator(
        onRefresh: () async {
          await ref.read(feedProvider.notifier).refresh();
        },
        child: Center(child: Text(state.error!)),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(feedProvider.notifier).refresh();
      },
      child: Padding(
        padding: EdgeInsetsGeometry.only(top: 28),
        child: Column(
          children: [
            CategoriesList(),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                controller: controller,
                padding: const EdgeInsets.symmetric(vertical: 16),
                itemCount: state.data.length + 1,
                itemBuilder: (context, index) {
                  // 🧱 Show posts
                  if (index < state.data.length) {
                    final item = state.data[index];
                    return ContentCard(content: item);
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
          ],
        ),
      ),
    );
  }
}
