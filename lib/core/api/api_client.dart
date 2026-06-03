import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/core/providers/locale_provider.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  final http.Client _client;
  final String baseUrl;
  final String? token;
  final Ref? ref;

  ApiClient({
    this.baseUrl = 'https://gyanswipe.greedchronicles.com/api',
    this.token,
    this.ref,
  }) : _client = http.Client();

  Future<http.Response> get(
    String endpoint,
    Map<String, dynamic>? queryParameters,
  ) async {
    String lang = 'en';
    if (ref != null) {
      lang = ref!.read(localeProvider).languageCode;
      queryParameters?['lang'] = lang;
    }
    final url = Uri.parse(
      '$baseUrl$endpoint${queryParameters != null ? '?${queryParameters.entries.map((e) => '${e.key}=${e.value}').join('&')}' : ''}',
    );
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    return await _client.get(url, headers: headers);
  }

  Future<http.Response> post(
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    try {
      final res = await _client.post(
        url,
        headers: headers,
        body: jsonEncode(body ?? {}),
      );
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<http.Response> put(
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    try {
      final res = await _client.put(
        url,
        headers: headers,
        body: jsonEncode(body ?? {}),
      );
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<http.Response> delete(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    try {
      final res = await _client.delete(url, headers: headers);
      return res;
    } catch (e) {
      rethrow;
    }
  }

  Future<http.Response> postMultipart(
    String endpoint, {
    Map<String, String>? fields,
    Map<String, File>? files,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final request = http.MultipartRequest('POST', url);

    // Add headers
    request.headers.addAll({
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    });

    // Add fields
    if (fields != null) {
      request.fields.addAll(fields);
    }

    // Add files
    if (files != null) {
      for (final entry in files.entries) {
        final file = entry.value;
        final fieldName = entry.key;
        request.files.add(
          await http.MultipartFile.fromPath(fieldName, file.path),
        );
      }
    }

    try {
      final streamedResponse = await request.send();
      return await http.Response.fromStream(streamedResponse);
    } catch (e) {
      rethrow;
    }
  }
}
