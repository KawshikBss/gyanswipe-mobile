import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/category/data/models/content_category.dart';
import 'package:gyanswipe_mobile/features/category/domain/repositories/category_repository.dart';

class FetchCategoriesUseCase {
  final CategoryRepository repository;
  FetchCategoriesUseCase(this.repository);

  Future<PaginatedResponse<ContentCategory>> call({
    int page = 1,
    required String deviceId,
  }) {
    return repository.fetchCategories(page: page, deviceId: deviceId);
  }
}
