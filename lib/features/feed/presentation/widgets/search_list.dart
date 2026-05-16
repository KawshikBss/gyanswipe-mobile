import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/widgets/content_card.dart';
import 'package:gyanswipe_mobile/features/feed/providers/search_provider.dart';

class SearchList extends ConsumerStatefulWidget {
  const SearchList({super.key});

  @override
  ConsumerState<SearchList> createState() => _SearchListState();
}

class _SearchListState extends ConsumerState<SearchList> {
  final controller = ScrollController();

  @override
  void initState() {
    super.initState();

    controller.addListener(() {
      if (!mounted) return;

      if (controller.position.pixels >=
          controller.position.maxScrollExtent - 200) {
        ref.read(searchProvider.notifier).fetchMore();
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
    final state = ref.watch(searchProvider);

    if (state.isLoading && state.data.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    }

    if (state.error != null) {
      return Center(child: Text(state.error!));
    }

    return Expanded(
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
    );
  }
}
