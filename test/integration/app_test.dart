import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:titanpartner/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:titanpartner/data/models/pagination_model.dart';
import 'package:titanpartner/data/models/service_model.dart';
import 'package:titanpartner/domain/models/service_result.dart';
import 'package:titanpartner/domain/repositories/service_repository.dart';
import 'package:titanpartner/presentation/bloc/service_bloc.dart';
import 'package:titanpartner/presentation/bloc/service_event.dart';
import 'package:titanpartner/presentation/pages/home_page.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'app_test.mocks.dart';

@GenerateMocks([ServiceRepository])
void main() {
  late MockServiceRepository mockRepository;

  setUp(() {
    mockRepository = MockServiceRepository();
  });

  group('App Integration Tests', () {
    testWidgets('complete flow: load first page and then next page',
        (WidgetTester tester) async {
      // Setup mock responses
      final firstPageServices = [
        ServiceModel(
          id: 1,
          service: 'Service 1',
          description: 'Description 1',
        ),
        ServiceModel(
          id: 2,
          service: 'Service 2',
          description: 'Description 2',
        ),
      ];

      final secondPageServices = [
        ServiceModel(
          id: 3,
          service: 'Service 3',
          description: 'Description 3',
        ),
      ];

      when(mockRepository.fetchServices(page: 1, limit: 10))
          .thenAnswer((_) async => ServiceResult(
                services: firstPageServices,
                pagination: PaginationModel(
                  currentPage: 1,
                  limit: 10,
                  totalRecords: 24,
                  totalPages: 3,
                  hasNextPage: true,
                  hasPreviousPage: false,
                ),
              ));

      when(mockRepository.fetchServices(page: 2, limit: 10))
          .thenAnswer((_) async => ServiceResult(
                services: secondPageServices,
                pagination: PaginationModel(
                  currentPage: 2,
                  limit: 10,
                  totalRecords: 24,
                  totalPages: 3,
                  hasNextPage: true,
                  hasPreviousPage: true,
                ),
              ));

      final bloc = ServiceBloc(mockRepository);
      final app = MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: BlocProvider<ServiceBloc>.value(
          value: bloc,
          child: const HomePage(),
        ),
      );

      await tester.pumpWidget(app);
      await tester.pump();

      bloc.add(FetchFirstPage());
      await tester.pump();
      await tester.pump();

      expect(find.text('Service 1'), findsOneWidget);
      expect(find.text('Service 2'), findsOneWidget);

      bloc.add(FetchNextPage());
      await tester.pump();
      await tester.pump();

      expect(find.text('Service 1'), findsOneWidget);
      expect(find.text('Service 2'), findsOneWidget);
      expect(find.text('Service 3'), findsOneWidget);
    });

    testWidgets('handles error state correctly', (WidgetTester tester) async {
      when(mockRepository.fetchServices(page: 1, limit: 10))
          .thenThrow(Exception('Network error'));

      final bloc = ServiceBloc(mockRepository);
      final app = MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: BlocProvider<ServiceBloc>.value(
          value: bloc,
          child: const HomePage(),
        ),
      );

      await tester.pumpWidget(app);
      await tester.pump();

      bloc.add(FetchFirstPage());
      await tester.pump();
      await tester.pump();

      expect(find.textContaining('Network error'), findsOneWidget);
    });
  });
}

