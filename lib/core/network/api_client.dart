import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/app_strings.dart';
import '../error/app_exception.dart';

class ApiClient {
  final String baseUrl;

  ApiClient(this.baseUrl);

  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? queryParams,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint')
          .replace(queryParameters: queryParams);

      final response = await http.get(uri).timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw const NetworkException(AppStrings.connectionTimeout);
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw ServerException(
          '${AppStrings.serverError}${response.statusCode}',
        );
      }
    } on SocketException catch (e) {
      if (e.message.contains(AppStrings.failedHostLookup) ||
          e.message.contains(AppStrings.networkUnreachable)) {
        throw const NetworkException(AppStrings.noInternetConnection);
      } else {
        throw NetworkException('${AppStrings.unableToConnect}${e.message}');
      }
    } on FormatException {
      throw const ParsingException(AppStrings.responseParsingFailed);
    } on http.ClientException catch (e) {
      final message = e.message.toLowerCase();
      if (message.contains(AppStrings.connectionRefused) ||
          message.contains(AppStrings.failedToConnect)) {
        throw const NetworkException(AppStrings.unableToConnectServer);
      } else if (message.contains(AppStrings.timeout)) {
        throw const NetworkException(AppStrings.connectionTimeout);
      } else {
        throw NetworkException('${AppStrings.networkError}${e.message}');
      }
    } on NetworkException {
      rethrow;
    } on ServerException {
      rethrow;
    } on ParsingException {
      rethrow;
    } catch (e) {
      throw UnknownException(e.toString());
    }
  }
}

