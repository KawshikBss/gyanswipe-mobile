import 'dart:convert';
import 'dart:io';
import 'package:gyanswipe_mobile/core/api/api_client.dart';
import 'package:gyanswipe_mobile/core/api/end_points.dart';
import 'package:gyanswipe_mobile/core/error/failures.dart';
import 'package:gyanswipe_mobile/core/models/paginated_response.dart';
import 'package:gyanswipe_mobile/core/services/device_service.dart';
import 'package:gyanswipe_mobile/features/category/data/models/content_category.dart';

class ToggleCategoryResponse {
  final String message;
  final bool active;
  ToggleCategoryResponse({required this.message, required this.active});
}

class CategoryRemoteDataSource {
  final ApiClient apiClient;
  CategoryRemoteDataSource(this.apiClient);

  Future<PaginatedResponse<ContentCategory>> fetchCategories({
    int page = 1,
    required String deviceId,
  }) async {
    try {
      final endpoint = EndPoints.categories;
      final response = await apiClient.get(endpoint, {
        'page': page,
        'device_id': deviceId,
      });
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return PaginatedResponse<ContentCategory>.fromJson(
          json,
          (item) => ContentCategory.fromJson(item),
        );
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

  Future<ToggleCategoryResponse> toggleCategoryPreference({
    required int contentId,
  }) async {
    try {
      final endpoint = EndPoints.toggleCategoryPreference.replaceFirst(
        ':id',
        contentId.toString(),
      );
      final deviceId = await DeviceService.getDeviceId();
      final response = await apiClient.post(
        endpoint,
        body: {'device_id': deviceId},
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return ToggleCategoryResponse(
          message: json['message'],
          active: json['active'],
        );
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
