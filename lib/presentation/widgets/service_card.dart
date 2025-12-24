import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/service_model.dart';
import '../pages/service_detail_page.dart';

class ServiceCard extends StatelessWidget {
  final ServiceModel service;
  final VoidCallback? onTap;

  const ServiceCard({
    super.key,
    required this.service,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accentColor = AppTheme.getAccentColor(service.id);

    return Card(
      margin: AppTheme.marginBottomM,
      elevation: AppTheme.elevationM,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusM),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTheme.radiusM),
        onTap: onTap ??
            () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ServiceDetailPage(service: service),
                ),
              );
            },
        child: Padding(
          padding: AppTheme.paddingL,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: AppTheme.accentBarWidth,
                height: AppTheme.accentBarHeight,
                decoration: BoxDecoration(
                  color: accentColor,
                  borderRadius: BorderRadius.circular(AppTheme.radiusXS),
                ),
              ),
              const SizedBox(width: AppTheme.spacingL),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.service,
                      style: AppTheme.headingSmall,
                    ),
                    const SizedBox(height: AppTheme.spacingM),
                    Text(
                      service.description,
                      style: AppTheme.bodyMediumGrey,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppTheme.spacingS),
              Icon(
                Icons.chevron_right,
                color: Colors.grey.shade400,
                size: AppTheme.iconSizeL,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

