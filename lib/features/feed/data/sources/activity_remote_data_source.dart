import 'dart:convert';
import 'dart:io';

import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/api/end_points.dart';
import 'package:gyanswipe_mobile/core/error/failures.dart';
import 'package:gyanswipe_mobile/core/services/device_service.dart';

class ActiivityResponse {
  final String message;
  final bool active;
  const ActiivityResponse({required this.message, required this.active});
}

class ActivityRemoteDataSource {
  final ApiClient apiClient;

  ActivityRemoteDataSource(this.apiClient);

  Future<ActiivityResponse> toggleActivity({
    required int contentId,
    required String action,
    int durationSeconds = 0,
    String source = 'feed',
  }) async {
    try {
      final deviceId = await DeviceService.getDeviceId();
      final endpoint = EndPoints.activityToggle;
      final response = await apiClient.post(
        endpoint,
        body: {
          'content_id': contentId,
          'action': action,
          'device_id': deviceId,
          'duration_seconds': durationSeconds,
          'source': source,
        },
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        final message = json['message'] as String;
        final active = json['active'] as bool;
        return ActiivityResponse(message: message, active: active);
      } else {
        throw ServerFailure('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw NetworkFailure('No Internet connection');
    } on FormatException {
      throw DataParsingFailure('Error parsing data');
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }

  Future<String> trackView({
    required int contentId,
    int durationSeconds = 0,
    String source = 'feed',
  }) async {
    try {
      final deviceId = await DeviceService.getDeviceId();
      final endpoint = EndPoints.trackView;
      final response = await apiClient.post(
        endpoint,
        body: {
          'content_id': contentId,
          'device_id': deviceId,
          'duration_seconds': durationSeconds,
          'source': source,
        },
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return json['message'] as String;
      } else {
        throw ServerFailure('Server error: ${response.statusCode}');
      }
    } on SocketException {
      throw NetworkFailure('No Internet connection');
    } on FormatException {
      throw DataParsingFailure('Error parsing data');
    } catch (e) {
      throw UnknownFailure(e.toString());
    }
  }
}
