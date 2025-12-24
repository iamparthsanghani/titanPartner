import '../../data/models/pagination_model.dart';
import '../../data/models/service_model.dart';

class ServiceResult {
  final List<ServiceModel> services;
  final PaginationModel pagination;

  ServiceResult({
    required this.services,
    required this.pagination,
  });
}

