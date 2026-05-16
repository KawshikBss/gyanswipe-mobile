import 'package:flutter/material.dart';
import 'package:gyanswipe_mobile/features/category/presentation/widgets/category_grid.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.center,
                child: Text(
                  'What are your interests?',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40),
              SingleChildScrollView(child: (CategoryGrid())),
            ],
          ),
        ),
      ),
    );
  }
}
