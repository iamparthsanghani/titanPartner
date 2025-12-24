import '../../core/network/api_client.dart';
import '../models/service_response_model.dart';

class ServiceRemoteDataSource {
  final ApiClient apiClient;

  ServiceRemoteDataSource(this.apiClient);

  Future<ServiceResponseModel> fetchServices({
    required int page,
    required int limit,
  }) async {
    final response = await apiClient.get(
      '/api/items.php',
      queryParams: {
        'page': page.toString(),
        'limit': limit.toString(),
      },
    );

    return ServiceResponseModel.fromJson(response);
  }
}

