import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/models/paginated_state.dart';
import 'package:gyanswipe_mobile/core/services/device_service.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/feed_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/feed_repository.dart';
import 'package:gyanswipe_mobile/features/feed/domain/usecases/fetch_saved_use_case.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref: ref);
});

final feedRemoteDataSourceProvider = Provider<FeedRemoteDataSource>((ref) {
  final api = ref.read(apiClientProvider);
  return FeedRemoteDataSource(api);
});

final feedRepositoryProvider = Provider<FeedRepository>((ref) {
  final datasource = ref.read(feedRemoteDataSourceProvider);
  return FeedRepositoryImpl(datasource);
});

final fetchSavedUseCaseProvider = Provider<FetchSavedUseCase>((ref) {
  final repo = ref.read(feedRepositoryProvider);
  return FetchSavedUseCase(repo);
});

final savedProvider =
    StateNotifierProvider<FeedNotifier, PaginatedState<Content>>((ref) {
      final useCase = ref.read(fetchSavedUseCaseProvider);

      return FeedNotifier(useCase);
    });

class FeedNotifier extends StateNotifier<PaginatedState<Content>> {
  final FetchSavedUseCase fetchSaved;

  FeedNotifier(this.fetchSaved) : super(PaginatedState<Content>.initial());

  /// 🟢 Initial Load
  Future<void> fetchInitial() async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true, error: null);

    try {
      final deviceId = await DeviceService.getDeviceId();
      final res = await fetchSaved(page: 1, deviceId: deviceId);

      state = PaginatedState<Content>(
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

      final res = await fetchSaved(page: nextPage, deviceId: deviceId);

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

  void updatePost(Content updatedPost) {
    state = state.copyWith(
      data: state.data.map((item) {
        if (item.id == updatedPost.id) {
          return updatedPost;
        }

        return item;
      }).toList(),
    );
  }
}
