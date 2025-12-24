import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:titanpartner/l10n/app_localizations.dart';

import 'package:titanpartner/core/network/api_client.dart';
import 'package:titanpartner/data/datasources/service_remote_datasource.dart';
import 'package:titanpartner/data/repositories/service_repository_impl.dart';
import 'package:titanpartner/presentation/bloc/service_bloc.dart';
import 'package:titanpartner/presentation/pages/home_page.dart';

void main() {
  testWidgets('App starts and shows HomePage', (WidgetTester tester) async {
    final apiClient = ApiClient('http://localhost:8000');
    final remoteDataSource = ServiceRemoteDataSource(apiClient);
    final repository = ServiceRepositoryImpl(remoteDataSource);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: BlocProvider(
          create: (_) => ServiceBloc(repository),
          child: const HomePage(),
        ),
      ),
    );

    await tester.pump();

    expect(find.byType(HomePage), findsOneWidget);
  });
}
