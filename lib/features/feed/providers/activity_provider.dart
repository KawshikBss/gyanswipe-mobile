import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/features/feed/data/sources/activity_remote_data_source.dart';
import 'package:gyanswipe_mobile/features/feed/domain/repositories/activity_repository.dart';
import 'package:gyanswipe_mobile/features/feed/domain/usecases/toggle_activity_use_case.dart';
import 'package:gyanswipe_mobile/features/feed/domain/usecases/track_view_use_case.dart';
import 'package:gyanswipe_mobile/features/feed/providers/content_provider.dart';

final activityRemoteDatasourceProvider = Provider<ActivityRemoteDataSource>((
  ref,
) {
  final apiClient = ref.watch(apiClientProvider);

  return ActivityRemoteDataSource(apiClient);
});

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  final datasource = ref.watch(activityRemoteDatasourceProvider);

  return ActivityRepositoryImpl(datasource);
});

final toggleActivityUsecaseProvider = Provider((ref) {
  final repository = ref.watch(activityRepositoryProvider);

  return ToggleActivityUseCase(repository);
});

final trackViewUsecaseProvider = Provider((ref) {
  final repository = ref.watch(activityRepositoryProvider);

  return TrackViewUseCase(repository);
});
