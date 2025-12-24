import '../models/service_result.dart';

abstract class ServiceRepository {
  Future<ServiceResult> fetchServices({
    required int page,
    required int limit,
  });
}

