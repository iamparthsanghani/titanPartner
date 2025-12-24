import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/service_model.dart';
import '../widgets/description_card.dart';
import '../widgets/service_header.dart';
import '../widgets/service_info_card.dart';

class ServiceDetailPage extends StatelessWidget {
  final ServiceModel service;

  const ServiceDetailPage({
    super.key,
    required this.service,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = AppTheme.getAccentColor(service.id);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.serviceDetails),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ServiceHeader(
              service: service,
              accentColor: accentColor,
            ),
            Padding(
              padding: AppTheme.paddingXXL,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.description, style: AppTheme.headingMedium),
                  const SizedBox(height: AppTheme.spacingM),
                  DescriptionCard(description: service.description),
                  const SizedBox(height: AppTheme.spacingXXXL),
                  ServiceInfoCard(
                    service: service,
                    accentColor: accentColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

