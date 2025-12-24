import '../../core/constants/app_strings.dart';

class ServiceModel {
  final int id;
  final String service;
  final String description;

  ServiceModel({
    required this.id,
    required this.service,
    required this.description,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    try {
      return ServiceModel(
        id: json['id'],
        service: json['service'],
        description: json['description'],
      );
    } catch (_) {
      throw FormatException(AppStrings.invalidServiceModelFormat);
    }
  }
}

