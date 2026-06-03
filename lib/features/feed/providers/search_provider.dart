import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/models/paginated_state.dart';
import 'package:gyanswipe_mobile/core/services/device_service.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/feed_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/feed_repository.dart';
import 'package:gyanswipe_mobile/features/feed/domain/usecases/fetch_search_use_case.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref: ref);
});

final searchRemoteDataSourceProvider = Provider<FeedRemoteDataSource>((ref) {
  final api = ref.read(apiClientProvider);
  return FeedRemoteDataSource(api);
});

final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  final datasource = ref.read(searchRemoteDataSourceProvider);
  return FeedRepositoryImpl(datasource);
});

final fetchSearchUseCaseProvider = Provider<FetchSearchUseCase>((ref) {
  final repo = ref.read(feedRepositoryProvider);
  return FetchSearchUseCase(repo);
});

final searchProvider =
    StateNotifierProvider<SearchNotifier, PaginatedState<Content>>((ref) {
      final useCase = ref.read(fetchSearchUseCaseProvider);

      return SearchNotifier(useCase);
    });

class SearchNotifier extends StateNotifier<PaginatedState<Content>> {
  final FetchSearchUseCase fetchSearch;

  SearchNotifier(this.fetchSearch) : super(PaginatedState<Content>.initial());

  /// 🟢 Initial Load
  Future<void> fetchInitial() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final deviceId = await DeviceService.getDeviceId();
      final res = await fetchSearch(
        page: 1,
        deviceId: deviceId,
        query: state.query ?? '',
        categoryIds: state.categoryIds ?? [],
      );

      state = PaginatedState<Content>(
        data: res.data,
        currentPage: res.currentPage,
        hasMore: res.hasMore,
        isLoading: false,
        error: null,
        query: state.query,
        categoryIds: state.categoryIds,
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

      final res = await fetchSearch(
        page: nextPage,
        deviceId: deviceId,
        query: state.query ?? '',
        categoryIds: state.categoryIds ?? [],
      );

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

  void updateQuery(String query) {
    state = state.copyWith(query: query);
    fetchInitial();
  }

  void updateCategories(List<int> categoryIds) {
    state = state.copyWith(categoryIds: categoryIds);
    fetchInitial();
  }
}
