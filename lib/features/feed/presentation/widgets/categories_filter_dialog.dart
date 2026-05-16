import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/category/presentation/providers/category_provider.dart';
import 'package:gyanswipe_mobile/features/feed/providers/search_provider.dart';

class CategoriesFilterDialog extends ConsumerStatefulWidget {
  const CategoriesFilterDialog({super.key});

  @override
  ConsumerState<CategoriesFilterDialog> createState() =>
      _CategoriesFilterDialogState();
}

class _CategoriesFilterDialogState
    extends ConsumerState<CategoriesFilterDialog> {
  late List<int> _selectedCategoryIds;
  @override
  void initState() {
    super.initState();
    _selectedCategoryIds = [];
    Future.microtask(() {
      ref.read(categoryProvider.notifier).fetchInitial();
      final state = ref.watch(searchProvider);
      _selectedCategoryIds = state.categoryIds ?? [];
    });
  }

  _fetchMore() {
    ref.read(categoryProvider.notifier).fetchMore();
  }

  _handleCategoryTap(int categoryId) {
    setState(() {
      if (_selectedCategoryIds.contains(categoryId)) {
        _selectedCategoryIds.remove(categoryId);
      } else {
        _selectedCategoryIds.add(categoryId);
      }
    });
    ref.read(searchProvider.notifier).updateCategories(_selectedCategoryIds);
  }

  _handleClear() {
    setState(() {
      _selectedCategoryIds = [];
    });
    ref.read(searchProvider.notifier).updateCategories(_selectedCategoryIds);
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
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 8 / 3,
                    physics: const NeverScrollableScrollPhysics(),
                    children: state.data
                        .map(
                          (category) => GestureDetector(
                            onTap: () => _handleCategoryTap(category.id),
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    _selectedCategoryIds.contains(category.id)
                                    ? Colors.deepOrangeAccent.withAlpha(20)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(
                                child: Text(
                                  category.name,
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  if (!state.data.isNotEmpty && state.isLoading)
                    const Center(
                      child: CircularProgressIndicator(
                        color: Colors.deepOrangeAccent,
                      ),
                    ),
                  if (!state.isLoading && state.hasMore)
                    GestureDetector(
                      onTap: _fetchMore,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.deepOrangeAccent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          'Load More',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (_selectedCategoryIds.isNotEmpty)
            ElevatedButton(
              onPressed: _handleClear,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Clear',
                    style: TextStyle(color: Colors.deepOrangeAccent),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.clear, color: Colors.deepOrangeAccent),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
