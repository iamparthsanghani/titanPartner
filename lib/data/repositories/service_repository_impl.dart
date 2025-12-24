import '../../domain/repositories/service_repository.dart';
import '../../domain/models/service_result.dart';
import '../datasources/service_remote_datasource.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceRemoteDataSource remoteDataSource;

  ServiceRepositoryImpl(this.remoteDataSource);

  @override
  Future<ServiceResult> fetchServices({
    required int page,
    required int limit,
  }) async {
    final response = await remoteDataSource.fetchServices(
      page: page,
      limit: limit,
    );

    return ServiceResult(
      services: response.data,
      pagination: response.pagination,
    );
  }
}

