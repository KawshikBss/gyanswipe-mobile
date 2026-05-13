import 'package:gyanswipe_mobile/features/feed/data/sources/activity_remote_data_source.dart';

abstract class ActivityRepository {
  Future<ActiivityResponse> toggleActivity({
    required int contentId,
    required String action,
  });

  Future<String> trackView({required int contentId});
}

class ActivityRepositoryImpl implements ActivityRepository {
  final ActivityRemoteDataSource remoteDatasource;

  ActivityRepositoryImpl(this.remoteDatasource);

  @override
  Future<ActiivityResponse> toggleActivity({
    required int contentId,
    required String action,
  }) {
    return remoteDatasource.toggleActivity(
      contentId: contentId,
      action: action,
    );
  }

  @override
  Future<String> trackView({required int contentId}) {
    return remoteDatasource.trackView(contentId: contentId);
  }
}
