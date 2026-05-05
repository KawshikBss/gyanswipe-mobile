import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/feed_remote_data_source.dart';

abstract class FeedRepository {
  Future<PaginatedResponse<Content>> fetchFeeds({int page = 1});
}

class FeedRepositoryImpl implements FeedRepository {
  final FeedRemoteDataSource remoteDataSource;

  FeedRepositoryImpl(this.remoteDataSource);
  @override
  Future<PaginatedResponse<Content>> fetchFeeds({int page = 1}) {
    return remoteDataSource.fetchFeeds(page: page);
  }
}
