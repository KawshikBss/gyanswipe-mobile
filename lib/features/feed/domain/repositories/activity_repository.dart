import 'package:gyanswipe_mobile/features/feed/data/sources/activity_remote_data_source.dart';

abstract class ActivityRepository {
  Future<String> toggleActivity({
    required int contentId,
    required String action,
  });

  // Future<void> trackView({required int contentId});
}

class ActivityRepositoryImpl implements ActivityRepository {
  final ActivityRemoteDataSource remoteDatasource;

  ActivityRepositoryImpl(this.remoteDatasource);

  @override
  Future<String> toggleActivity({
    required int contentId,
    required String action,
  }) {
    return remoteDatasource.toggleActivity(
      contentId: contentId,
      action: action,
    );
  }

  /* @override
  Future<void> trackView({
    required int contentId,
  }) {
    return remoteDatasource.trackView(
      contentId: contentId,
    );
  } */
}
