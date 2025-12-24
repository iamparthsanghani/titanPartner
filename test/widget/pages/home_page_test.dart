import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:titanpartner/l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:titanpartner/core/widgets/custom_loader.dart';
import 'package:titanpartner/data/models/pagination_model.dart';
import 'package:titanpartner/data/models/service_model.dart';
import 'package:titanpartner/domain/models/service_result.dart';
import 'package:titanpartner/domain/repositories/service_repository.dart';
import 'package:titanpartner/presentation/bloc/service_bloc.dart';
import 'package:titanpartner/presentation/bloc/service_state.dart';
import 'package:titanpartner/presentation/pages/home_page.dart';

import 'home_page_test.mocks.dart';

@GenerateMocks([ServiceRepository])
void main() {
  late MockServiceRepository mockRepository;

  setUp(() {
    mockRepository = MockServiceRepository();
  });

  Widget createTestWidget(ServiceBloc bloc) {
    return MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      home: BlocProvider<ServiceBloc>(
        create: (_) => bloc,
        child: const HomePage(),
      ),
    );
  }

  group('HomePage', () {
    testWidgets('displays loading indicator when state is ServiceLoading',
        (WidgetTester tester) async {
      final bloc = ServiceBloc(mockRepository);
      when(mockRepository.fetchServices(page: 1, limit: 10))
          .thenAnswer((_) async => throw Exception('Should not be called'));

      await tester.pumpWidget(createTestWidget(bloc));
      await tester.pump();
      
      bloc.emit(const ServiceLoading());
      await tester.pump();
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.byType(CustomLoader), findsOneWidget);
    });

    testWidgets('displays error message when state is ServiceError',
        (WidgetTester tester) async {
      final bloc = ServiceBloc(mockRepository);
      when(mockRepository.fetchServices(page: 1, limit: 10))
          .thenThrow(Exception('Test error'));

      await tester.pumpWidget(createTestWidget(bloc));
      await tester.pump();
      await tester.pump();

      expect(find.text('Test error'), findsOneWidget);
    });

    testWidgets('displays services list when state is ServiceLoaded',
        (WidgetTester tester) async {
      final bloc = ServiceBloc(mockRepository);
      when(mockRepository.fetchServices(page: 1, limit: 10))
          .thenAnswer((_) async => ServiceResult(
                services: [
                  ServiceModel(
                    id: 1,
                    service: 'Test Service',
                    description: 'Test Description',
                  ),
                ],
                pagination: PaginationModel(
                  currentPage: 1,
                  limit: 10,
                  totalRecords: 1,
                  totalPages: 1,
                  hasNextPage: false,
                  hasPreviousPage: false,
                ),
              ));

      await tester.pumpWidget(createTestWidget(bloc));
      await tester.pump();
      await tester.pump();

      expect(find.text('Test Service'), findsOneWidget);
      expect(find.text('Test Description'), findsOneWidget);
    });
  });
}

