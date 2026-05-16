import 'package:gyanswipe_mobile/features/category/data/sources/category_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/category/domain/repositories/category_repository.dart';

class ToggleCategoryPreferenceUseCase {
  final CategoryRepository repository;
  ToggleCategoryPreferenceUseCase(this.repository);

  Future<ToggleCategoryResponse> call({required int contentId}) {
    return repository.toggleCategoryPreference(contentId: contentId);
  }
}
