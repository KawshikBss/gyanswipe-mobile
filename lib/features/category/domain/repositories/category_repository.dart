import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/category/data/models/content_category.dart';
import 'package:gyanswipe_mobile/features/category/data/sources/category_remote_data_source.dart';

abstract class CategoryRepository {
  Future<PaginatedResponse<ContentCategory>> fetchCategories({
    int page = 1,
    required String deviceId,
  });
  Future<ToggleCategoryResponse> toggleCategoryPreference({
    required int contentId,
  });
}

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryRemoteDataSource categoryRemoteDataSource;
  CategoryRepositoryImpl(this.categoryRemoteDataSource);

  @override
  Future<PaginatedResponse<ContentCategory>> fetchCategories({
    int page = 1,
    required String deviceId,
  }) async {
    return categoryRemoteDataSource.fetchCategories(
      page: page,
      deviceId: deviceId,
    );
  }

  @override
  Future<ToggleCategoryResponse> toggleCategoryPreference({
    required int contentId,
  }) async {
    return categoryRemoteDataSource.toggleCategoryPreference(
      contentId: contentId,
    );
  }
}
