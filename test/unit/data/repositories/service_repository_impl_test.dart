import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:titanpartner/data/datasources/service_remote_datasource.dart';
import 'package:titanpartner/data/models/pagination_model.dart';
import 'package:titanpartner/data/models/service_model.dart';
import 'package:titanpartner/data/models/service_response_model.dart';
import 'package:titanpartner/data/repositories/service_repository_impl.dart';

import 'service_repository_impl_test.mocks.dart';

@GenerateMocks([ServiceRemoteDataSource])
void main() {
  late ServiceRepositoryImpl repository;
  late MockServiceRemoteDataSource mockRemoteDataSource;

  setUp(() {
    mockRemoteDataSource = MockServiceRemoteDataSource();
    repository = ServiceRepositoryImpl(mockRemoteDataSource);
  });

  group('ServiceRepositoryImpl', () {
    final tServiceResponse = ServiceResponseModel(
      success: true,
      api: 'Titan Group Partners Demo API',
      version: 'v1',
      timestamp: '2025-12-24 06:00:07',
      pagination: PaginationModel(
        currentPage: 1,
        limit: 10,
        totalRecords: 24,
        totalPages: 3,
        hasNextPage: true,
        hasPreviousPage: false,
      ),
      data: [
        ServiceModel(
          id: 1,
          service: 'Test Service',
          description: 'Test Description',
        ),
      ],
    );

    test('should return ServiceResult when data source call is successful', () async {
      // arrange
      when(mockRemoteDataSource.fetchServices(page: 1, limit: 10))
          .thenAnswer((_) async => tServiceResponse);

      // act
      final result = await repository.fetchServices(page: 1, limit: 10);

      // assert
      expect(result.services.length, 1);
      expect(result.services.first.id, 1);
      expect(result.pagination.hasNextPage, true);
      verify(mockRemoteDataSource.fetchServices(page: 1, limit: 10)).called(1);
    });
  });
}

