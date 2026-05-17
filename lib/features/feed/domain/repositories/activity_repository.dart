import 'package:gyanswipe_mobile/features/feed/data/sources/activity_remote_data_source.dart';

abstract class ActivityRepository {
  Future<ActiivityResponse> toggleActivity({
    required int contentId,
    required String action,
    int durationSeconds = 0,
    String source = 'feed',
  });

  Future<String> trackView({
    required int contentId,
    int durationSeconds = 0,
    String source = 'feed',
  });
}

class ActivityRepositoryImpl implements ActivityRepository {
  final ActivityRemoteDataSource remoteDatasource;

  ActivityRepositoryImpl(this.remoteDatasource);

  @override
  Future<ActiivityResponse> toggleActivity({
    required int contentId,
    required String action,
    int durationSeconds = 0,
    String source = 'feed',
  }) {
    return remoteDatasource.toggleActivity(
      contentId: contentId,
      action: action,
      durationSeconds: durationSeconds,
      source: source,
    );
  }

  @override
  Future<String> trackView({
    required int contentId,
    int durationSeconds = 0,
    String source = 'feed',
  }) {
    return remoteDatasource.trackView(
      contentId: contentId,
      durationSeconds: durationSeconds,
      source: source,
    );
  }
}
