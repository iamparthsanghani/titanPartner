import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:titanpartner/l10n/app_localizations.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/custom_loader.dart';
import '../bloc/service_bloc.dart';
import '../bloc/service_event.dart';
import '../bloc/service_state.dart';
import '../widgets/error_widget.dart';
import '../widgets/service_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<ServiceBloc>().add(FetchFirstPage());

    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - AppTheme.scrollThreshold) {
      context.read<ServiceBloc>().add(FetchNextPage());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.servicesTitle)),
      body: BlocBuilder<ServiceBloc, ServiceState>(
        builder: (context, state) {
          if (state is ServiceLoading) {
            return const Center(child: CustomLoader());
          }

          if (state is ServiceError) {
            return ErrorDisplayWidget(message: state.message);
          }

          if (state is ServiceLoaded) {
            return ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.only(
                left: AppTheme.spacingL,
                right: AppTheme.spacingL,
                top: AppTheme.spacingS,
                bottom: AppTheme.spacingS,
              ),
              itemCount: state.hasMore
                  ? state.services.length + 1
                  : state.services.length,
              itemBuilder: (context, index) {
                if (index >= state.services.length) {
                  return Padding(
                    padding: AppTheme.paddingVerticalL,
                    child: const Center(child: CustomLoader()),
                  );
                }

                return ServiceCard(service: state.services[index]);
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
