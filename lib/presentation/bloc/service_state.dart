import 'package:equatable/equatable.dart';
import '../../data/models/pagination_model.dart';
import '../../data/models/service_model.dart';

abstract class ServiceState extends Equatable {
  const ServiceState();

  @override
  List<Object?> get props => [];
}

class ServiceInitial extends ServiceState {
  const ServiceInitial();

  @override
  List<Object?> get props => [];
}

class ServiceLoading extends ServiceState {
  const ServiceLoading();

  @override
  List<Object?> get props => [];
}

class ServiceLoaded extends ServiceState {
  final List<ServiceModel> services;
  final bool hasMore;
  final PaginationModel? pagination;

  const ServiceLoaded({
    required this.services,
    required this.hasMore,
    this.pagination,
  });

  @override
  List<Object?> get props => [services, hasMore, pagination];
}

class ServiceError extends ServiceState {
  final String message;

  const ServiceError(this.message);

  @override
  List<Object?> get props => [message];
}

