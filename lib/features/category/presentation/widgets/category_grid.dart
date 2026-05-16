import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/category/presentation/providers/category_provider.dart';
import 'package:gyanswipe_mobile/features/category/presentation/widgets/category_item.dart';

class CategoryGrid extends ConsumerStatefulWidget {
  const CategoryGrid({super.key});

  @override
  ConsumerState<CategoryGrid> createState() => _CategoryGridState();
}

class _CategoryGridState extends ConsumerState<CategoryGrid> {
  final controller = ScrollController();
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(categoryProvider.notifier).fetchInitial();
    });
  }

  _fetchMore() {
    ref.read(categoryProvider.notifier).fetchMore();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(categoryProvider);

    if (state.isLoading && state.data.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.deepOrangeAccent),
      );
    }

    if (state.error != null) {
      return Center(child: Text(state.error!));
    }
    return Column(
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 8 / 3,
          physics: const NeverScrollableScrollPhysics(),
          children: state.data
              .map((category) => CategoryItem(category: category))
              .toList(),
        ),
        if (!state.data.isNotEmpty && state.isLoading)
          const Center(
            child: CircularProgressIndicator(color: Colors.deepOrangeAccent),
          ),
        if (!state.isLoading && state.hasMore)
          GestureDetector(
            onTap: _fetchMore,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.deepOrangeAccent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text('Load More', style: TextStyle(color: Colors.white)),
            ),
          ),
      ],
    );
  }
}
