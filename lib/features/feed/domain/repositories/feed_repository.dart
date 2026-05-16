import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/feed_remote_data_source.dart';

abstract class FeedRepository {
  Future<PaginatedResponse<Content>> fetchFeeds({
    int page = 1,
    required String deviceId,
  });
  Future<PaginatedResponse<Content>> fetchSaved({
    int page = 1,
    required String deviceId,
  });
  Future<PaginatedResponse<Content>> fetchSearchResults({
    int page = 1,
    required String deviceId,
    required String query,
    List<int> categoryIds = const [],
  });
}

class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remoteDataSource;

  FeedRepositoryImpl(this.remoteDataSource);

  @override
  Future<PaginatedResponse<Content>> fetchFeeds({
    int page = 1,
    required String deviceId,
  }) {
    return remoteDataSource.fetchFeeds(page: page, deviceId: deviceId);
  }

  @override
  Future<PaginatedResponse<Content>> fetchSaved({
    int page = 1,
    required String deviceId,
  }) {
    return remoteDataSource.fetchSaved(page: page, deviceId: deviceId);
  }

  @override
  Future<PaginatedResponse<Content>> fetchSearchResults({
    int page = 1,
    required String deviceId,
    required String query,
    List<int> categoryIds = const [],
  }) {
    return remoteDataSource.fetchSearchResults(
      page: page,
      deviceId: deviceId,
      query: query,
      categoryIds: categoryIds,
    );
  }
}
