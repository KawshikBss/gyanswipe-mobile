import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/category/data/models/content_category.dart';
import 'package:gyanswipe_mobile/features/category/presentation/providers/category_provider.dart';

class CategoryItem extends ConsumerStatefulWidget {
  final ContentCategory category;
  const CategoryItem({super.key, required this.category});

  @override
  ConsumerState<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends ConsumerState<CategoryItem> {
  late bool _isPreferred;

  @override
  void initState() {
    super.initState();
    _isPreferred = widget.category.isPreferred;
  }

  _handleTogglePreference(context, ref) async {
    setState(() {
      _isPreferred = !_isPreferred;
    });
    final usecase = ref.read(toggleCategoryPreferenceUseCaseProvider);
    final response = await usecase(contentId: widget.category.id);
    if (response.active != _isPreferred) {
      setState(() {
        _isPreferred = response.active;
      });
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response.message)));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _handleTogglePreference(context, ref),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: _isPreferred
              ? Colors.deepOrangeAccent.withAlpha(20)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(widget.category.name, style: TextStyle(fontSize: 16)),
        ),
      ),
    );
  }
}
