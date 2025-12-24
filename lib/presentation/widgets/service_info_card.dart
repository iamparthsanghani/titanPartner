import 'package:flutter/material.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/service_model.dart';
import 'info_row.dart';

class ServiceInfoCard extends StatelessWidget {
  final ServiceModel service;
  final Color accentColor;

  const ServiceInfoCard({
    super.key,
    required this.service,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppTheme.paddingXL,
      decoration: AppTheme.infoCardDecoration(accentColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                color: accentColor,
                size: AppTheme.iconSizeM,
              ),
              const SizedBox(width: AppTheme.spacingS),
              Text(
                AppStrings.serviceInformation,
                style: AppTheme.headingSmall.copyWith(
                  color: AppTheme.getAccentColorDark(accentColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingL),
          InfoRow(
            label: AppStrings.serviceId,
            value: '${service.id}',
          ),
          const Divider(height: AppTheme.spacingXXL),
          InfoRow(
            label: AppStrings.serviceName,
            value: service.service,
          ),
        ],
      ),
    );
  }
}

