import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/services/device_service.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/content_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/content_repository.dart';
import 'package:gyanswipe_mobile/features/feed/domain/usecases/get_content_use_case.dart';
import 'package:gyanswipe_mobile/features/feed/providers/feed_provider.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref: ref);
});

final contentRemoteDataSourceProvider = Provider<ContentRemoteDataSource>((
  ref,
) {
  final api = ref.read(apiClientProvider);
  return ContentRemoteDataSource(api);
});

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  final datasource = ref.read(contentRemoteDataSourceProvider);
  return ContentRepositoryImpl(datasource);
});

final fetchContentUseCaseProvider = Provider<GetContentUseCase>((ref) {
  final repo = ref.read(contentRepositoryProvider);
  return GetContentUseCase(repo);
});

final contentProvider =
    StateNotifierProvider.family<ContentNotifier, ContentState, String>((
      ref,
      id,
    ) {
      final repo = ref.read(contentRepositoryProvider);
      return ContentNotifier(repo, id, ref);
    });

class ContentState {
  final Content? content;
  final bool isLoading;
  final String? error;

  ContentState({this.content, required this.isLoading, this.error});

  factory ContentState.initial() => ContentState(isLoading: false);
}

class ContentNotifier extends StateNotifier<ContentState> {
  final ContentRepository repo;
  final String id;
  final Ref ref;

  ContentNotifier(this.repo, this.id, this.ref) : super(ContentState.initial());

  Future<void> fetch() async {
    state = ContentState(isLoading: true);

    try {
      // 🔥 STEP 1: Check feed cache
      final feedState = ref.read(feedProvider);

      final cached = feedState.data.cast<Content?>().firstWhere(
        (item) => item?.id.toString() == id,
        orElse: () => null,
      );

      state = ContentState(content: cached, isLoading: false);

      // 🔥 STEP 2: Fetch fresh data (optional but recommended)
      final deviceId = await DeviceService.getDeviceId();
      final fresh = await repo.getContent(id, deviceId);

      state = ContentState(content: fresh, isLoading: false);
    } catch (e) {
      state = ContentState(isLoading: false, error: e.toString());
    }
  }
}
