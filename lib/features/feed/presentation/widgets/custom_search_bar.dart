import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/widgets/categories_filter_dialog.dart';
import 'package:gyanswipe_mobile/features/feed/providers/search_provider.dart';

class CustomSearchBar extends ConsumerStatefulWidget {
  const CustomSearchBar({super.key});

  @override
  ConsumerState<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends ConsumerState<CustomSearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _controller.addListener(() {
      ref.read(searchProvider.notifier).updateQuery(_controller.text);
    });
  }

  _handleFilter() {
    showDialog(
      context: context,
      builder: (context) => Dialog(child: CategoriesFilterDialog()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);
    return Padding(
      padding: const EdgeInsetsGeometry.symmetric(horizontal: 10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              style: TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Search for content',
                hintStyle: TextStyle(color: Colors.black54),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                fillColor: Colors.grey[200],
                filled: true,
                prefixIcon: Icon(Icons.search, color: Colors.black),
                suffix: state.query != null && state.query!.isNotEmpty
                    ? GestureDetector(
                        onTap: () {
                          _controller.clear();
                        },
                        child: Icon(Icons.close, color: Colors.black54),
                      )
                    : null,
                contentPadding: EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 16,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          IconButton(
            onPressed: _handleFilter,
            icon: Icon(Icons.filter_list, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
