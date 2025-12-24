import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class DescriptionCard extends StatelessWidget {
  final String description;

  const DescriptionCard({
    super.key,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppTheme.paddingXL,
      decoration: AppTheme.descriptionCardDecoration,
      child: Text(
        description,
        style: AppTheme.bodyLarge.copyWith(
          color: Colors.grey.shade800,
        ),
      ),
    );
  }
}

