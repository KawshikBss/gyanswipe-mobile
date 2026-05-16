import 'package:flutter/material.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/widgets/custom_search_bar.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/widgets/search_list.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(top: 28),
      child: Column(
        children: [CustomSearchBar(), const SizedBox(height: 16), SearchList()],
      ),
    );
  }
}
