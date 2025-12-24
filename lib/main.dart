import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:titanpartner/l10n/app_localizations.dart';

import 'core/config/api_config.dart';
import 'core/constants/app_strings.dart';
import 'core/network/api_client.dart';
import 'data/datasources/service_remote_datasource.dart';
import 'data/repositories/service_repository_impl.dart';
import 'presentation/bloc/service_bloc.dart';
import 'presentation/pages/home_page.dart';

void main() {
  final apiClient = ApiClient(ApiConfig.baseUrl);
  final remoteDataSource = ServiceRemoteDataSource(apiClient);
  final repository = ServiceRepositoryImpl(remoteDataSource);

  runApp(TitanApp(repository: repository));
}

class TitanApp extends StatelessWidget {
  final ServiceRepositoryImpl repository;

  const TitanApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ServiceBloc(repository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppStrings.appTitle,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en')],
        home: const HomePage(),
      ),
    );
  }
}
