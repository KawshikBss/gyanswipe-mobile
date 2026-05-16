import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/models/paginated_state.dart';
import 'package:gyanswipe_mobile/core/services/device_service.dart';
import 'package:gyanswipe_mobile/features/category/data/models/content_category.dart';
import 'package:gyanswipe_mobile/features/category/data/sources/category_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/category/domain/repositories/category_repository.dart';
import 'package:gyanswipe_mobile/features/category/domain/usecases/fetch_categories_use_case.dart';
import 'package:gyanswipe_mobile/features/category/domain/usecases/toggle_category_preference_use_case.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final categoryRemoteDataSourceProvider = Provider<CategoryRemoteDataSource>((
  ref,
) {
  final api = ref.read(apiClientProvider);
  return CategoryRemoteDataSource(api);
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  final datasource = ref.read(categoryRemoteDataSourceProvider);
  return CategoryRepositoryImpl(datasource);
});

final fetchCategoriesUseCaseProvider = Provider<FetchCategoriesUseCase>((ref) {
  final repo = ref.read(categoryRepositoryProvider);
  return FetchCategoriesUseCase(repo);
});

final toggleCategoryPreferenceUseCaseProvider =
    Provider<ToggleCategoryPreferenceUseCase>((ref) {
      final repo = ref.read(categoryRepositoryProvider);
      return ToggleCategoryPreferenceUseCase(repo);
    });

final categoryProvider =
    StateNotifierProvider<CategoryNotifier, PaginatedState<ContentCategory>>((
      ref,
    ) {
      final useCase = ref.read(fetchCategoriesUseCaseProvider);
      return CategoryNotifier(useCase);
    });

class CategoryNotifier extends StateNotifier<PaginatedState<ContentCategory>> {
  final FetchCategoriesUseCase fetchCategories;

  CategoryNotifier(this.fetchCategories)
    : super(PaginatedState<ContentCategory>.initial());

  /// 🟢 Initial Load
  Future<void> fetchInitial() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final deviceId = await DeviceService.getDeviceId();
      final res = await fetchCategories(page: 1, deviceId: deviceId);

      state = PaginatedState<ContentCategory>(
        data: res.data,
        currentPage: res.currentPage,
        hasMore: res.hasMore,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 🔁 Infinite Scroll
  Future<void> fetchMore() async {
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final deviceId = await DeviceService.getDeviceId();

      final nextPage = state.currentPage + 1;

      final res = await fetchCategories(page: nextPage, deviceId: deviceId);

      state = state.copyWith(
        data: [...state.data, ...res.data],
        currentPage: res.currentPage,
        hasMore: res.hasMore,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  /// 🔄 Refresh
  Future<void> refresh() async {
    await fetchInitial();
  }
}
