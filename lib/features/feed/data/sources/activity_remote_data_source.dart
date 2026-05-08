import 'dart:convert';
import 'dart:io';

import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/api/end_points.dart';
import 'package:gyanswipe_mobile/core/error/failures.dart';
import 'package:gyanswipe_mobile/core/services/device_service.dart';

class ActivityRemoteDataSource {
  final ApiClient apiClient;

  ActivityRemoteDataSource(this.apiClient);

  Future<String> toggleActivity({
    required int contentId,
    required String action,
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
