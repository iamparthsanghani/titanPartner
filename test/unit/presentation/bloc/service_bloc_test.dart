import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:titanpartner/data/models/pagination_model.dart';
import 'package:titanpartner/data/models/service_model.dart';
import 'package:titanpartner/domain/models/service_result.dart';
import 'package:titanpartner/domain/repositories/service_repository.dart';
import 'package:titanpartner/presentation/bloc/service_bloc.dart';
import 'package:titanpartner/presentation/bloc/service_event.dart';
import 'package:titanpartner/presentation/bloc/service_state.dart';

import 'service_bloc_test.mocks.dart';

@GenerateMocks([ServiceRepository])
void main() {
  late ServiceBloc bloc;
  late MockServiceRepository mockRepository;

  setUp(() {
    mockRepository = MockServiceRepository();
    bloc = ServiceBloc(mockRepository);
  });

  tearDown(() {
    bloc.close();
  });

  group('ServiceBloc', () {
    final tServices = [
      ServiceModel(
        id: 1,
        service: 'Test Service 1',
        description: 'Test Description 1',
      ),
      ServiceModel(
        id: 2,
        service: 'Test Service 2',
        description: 'Test Description 2',
      ),
    ];

    final tPagination = PaginationModel(
      currentPage: 1,
      limit: 10,
      totalRecords: 24,
      totalPages: 3,
      hasNextPage: true,
      hasPreviousPage: false,
    );

    test('initial state should be ServiceInitial', () {
      expect(bloc.state, equals(const ServiceInitial()));
    });

    blocTest<ServiceBloc, ServiceState>(
      'emits [ServiceLoading, ServiceLoaded] when FetchFirstPage is added',
      build: () {
        when(mockRepository.fetchServices(page: 1, limit: 10))
            .thenAnswer((_) async => ServiceResult(
                  services: tServices,
                  pagination: tPagination,
                ));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchFirstPage()),
      expect: () => [
        const ServiceLoading(),
        ServiceLoaded(
          services: tServices,
          hasMore: true,
          pagination: tPagination,
        ),
      ],
      verify: (_) {
        verify(mockRepository.fetchServices(page: 1, limit: 10)).called(1);
      },
    );

    blocTest<ServiceBloc, ServiceState>(
      'emits ServiceError when FetchFirstPage fails',
      build: () {
        when(mockRepository.fetchServices(page: 1, limit: 10))
            .thenThrow(Exception('Error'));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchFirstPage()),
      expect: () => [
        const ServiceLoading(),
        ServiceError('Error'),
      ],
    );

    blocTest<ServiceBloc, ServiceState>(
      'emits ServiceLoaded with more data when FetchNextPage is added',
      build: () {
        when(mockRepository.fetchServices(page: 1, limit: 10))
            .thenAnswer((_) async => ServiceResult(
                  services: tServices,
                  pagination: tPagination,
                ));
        final nextPagePagination = PaginationModel(
          currentPage: 2,
          limit: 10,
          totalRecords: 24,
          totalPages: 3,
          hasNextPage: true,
          hasPreviousPage: true,
        );
        when(mockRepository.fetchServices(page: 2, limit: 10))
            .thenAnswer((_) async => ServiceResult(
                  services: [
                    ServiceModel(
                      id: 3,
                      service: 'Test Service 3',
                      description: 'Test Description 3',
                    ),
                  ],
                  pagination: nextPagePagination,
                ));
        return bloc;
      },
      act: (bloc) {
        bloc.add(FetchFirstPage());
        bloc.add(FetchNextPage());
      },
      expect: () => [
        isA<ServiceLoading>(),
        isA<ServiceLoaded>()
            .having((s) => s.services.length, 'services length', 2)
            .having((s) => s.hasMore, 'hasMore', true),
        isA<ServiceLoaded>()
            .having((s) => s.services.length, 'services length', 3)
            .having((s) => s.hasMore, 'hasMore', true),
      ],
    );
  });
}

