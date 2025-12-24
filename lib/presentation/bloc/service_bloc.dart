import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/error/app_exception.dart';
import '../../data/models/pagination_model.dart';
import '../../domain/repositories/service_repository.dart';
import 'service_event.dart';
import 'service_state.dart';

class ServiceBloc extends Bloc<ServiceEvent, ServiceState> {
  final ServiceRepository repository;

  int _currentPage = 1;
  final int _limit = 10;
  bool _isFetching = false;
  bool _hasMore = true;
  PaginationModel? _pagination;

  final List _services = [];

  ServiceBloc(this.repository) : super(ServiceInitial()) {
    on<FetchFirstPage>(_onFetchFirstPage);
    on<FetchNextPage>(_onFetchNextPage);
  }

  Future<void> _onFetchFirstPage(
    FetchFirstPage event,
    Emitter<ServiceState> emit,
  ) async {
    try {
      emit(ServiceLoading());
      _currentPage = 1;
      _hasMore = true;
      _services.clear();

      final result = await repository.fetchServices(
        page: _currentPage,
        limit: _limit,
      );

      _services.addAll(result.services);
      _hasMore = result.pagination.hasNextPage;
      _pagination = result.pagination;

      emit(ServiceLoaded(
        services: List.from(_services),
        hasMore: _hasMore,
        pagination: _pagination,
      ));
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ServiceError(errorMessage));
    }
  }

  Future<void> _onFetchNextPage(
    FetchNextPage event,
    Emitter<ServiceState> emit,
  ) async {
    if (_isFetching || !_hasMore) return;

    _isFetching = true;

    try {
      _currentPage++;

      final result = await repository.fetchServices(
        page: _currentPage,
        limit: _limit,
      );

      _services.addAll(result.services);
      _hasMore = result.pagination.hasNextPage;
      _pagination = result.pagination;

      emit(ServiceLoaded(
        services: List.from(_services),
        hasMore: _hasMore,
        pagination: _pagination,
      ));
    } catch (e) {
      final errorMessage = _getErrorMessage(e);
      emit(ServiceError(errorMessage));
    } finally {
      _isFetching = false;
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error is AppException) {
      return error.message;
    } else if (error is Exception) {
      return error.toString().replaceFirst('Exception: ', '');
    } else {
      return error.toString();
    }
  }
}

