import 'pagination_model.dart';
import 'service_model.dart';

class ServiceResponseModel {
  final bool success;
  final String api;
  final String version;
  final String timestamp;
  final PaginationModel pagination;
  final List<ServiceModel> data;

  ServiceResponseModel({
    required this.success,
    required this.api,
    required this.version,
    required this.timestamp,
    required this.pagination,
    required this.data,
  });

  factory ServiceResponseModel.fromJson(Map<String, dynamic> json) {
    return ServiceResponseModel(
      success: json['success'] as bool,
      api: json['api'] as String,
      version: json['version'] as String,
      timestamp: json['timestamp'] as String,
      pagination: PaginationModel.fromJson(
        json['pagination'] as Map<String, dynamic>,
      ),
      data: (json['data'] as List)
          .map((e) => ServiceModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

