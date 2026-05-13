import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/features/feed/data/models/content.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/feed_repository.dart';

class FetchFeedUseCase {
  final FeedRepository repository;

  FetchFeedUseCase(this.repository);

  Future<PaginatedResponse<Content>> call({
    int page = 1,
    required String deviceId,
  }) {
    return repository.fetchFeeds(page: page, deviceId: deviceId);
  }
}
