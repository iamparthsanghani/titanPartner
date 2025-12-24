import '../models/service_result.dart';
import '../repositories/service_repository.dart';

class FetchServicesUseCase {
  final ServiceRepository repository;

  FetchServicesUseCase({required this.repository});

  Future<ServiceResult> call({
    required int page,
    required int limit,
  }) async {
    return await repository.fetchServices(page: page, limit: limit);
  }
}

