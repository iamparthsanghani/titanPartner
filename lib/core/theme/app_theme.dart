import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // Colors
  static const Color primaryColor = Colors.blue;
  static const Color errorColor = Colors.red;
  static const Color successColor = Colors.green;
  
  static const List<Color> accentColors = [
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
    Colors.pink,
    Colors.indigo,
    Colors.amber,
  ];

  static Color getAccentColor(int id) {
    return accentColors[id % accentColors.length];
  }

  static List<Color> getAccentColorShades(Color color) {
    if (color == Colors.blue) {
      return [Colors.blue.shade400, Colors.blue.shade600];
    } else if (color == Colors.green) {
      return [Colors.green.shade400, Colors.green.shade600];
    } else if (color == Colors.orange) {
      return [Colors.orange.shade400, Colors.orange.shade600];
    } else if (color == Colors.purple) {
      return [Colors.purple.shade400, Colors.purple.shade600];
    } else if (color == Colors.teal) {
      return [Colors.teal.shade400, Colors.teal.shade600];
    } else if (color == Colors.pink) {
      return [Colors.pink.shade400, Colors.pink.shade600];
    } else if (color == Colors.indigo) {
      return [Colors.indigo.shade400, Colors.indigo.shade600];
    } else if (color == Colors.amber) {
      return [Colors.amber.shade400, Colors.amber.shade600];
    }
    return [Colors.blue.shade400, Colors.blue.shade600];
  }

  static Color getAccentColorDark(Color color) {
    if (color == Colors.blue) return Colors.blue.shade700;
    if (color == Colors.green) return Colors.green.shade700;
    if (color == Colors.orange) return Colors.orange.shade700;
    if (color == Colors.purple) return Colors.purple.shade700;
    if (color == Colors.teal) return Colors.teal.shade700;
    if (color == Colors.pink) return Colors.pink.shade700;
    if (color == Colors.indigo) return Colors.indigo.shade700;
    if (color == Colors.amber) return Colors.amber.shade700;
    return Colors.blue.shade700;
  }

  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 12.0;
  static const double spacingL = 16.0;
  static const double spacingXL = 20.0;
  static const double spacingXXL = 24.0;
  static const double spacingXXXL = 32.0;

  // Border Radius
  static const double radiusXS = 2.0;
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 20.0;
  static const double radiusRound = 999.0;

  // Elevation
  static const double elevationS = 1.0;
  static const double elevationM = 2.0;
  static const double elevationL = 4.0;

  // Typography
  static const TextStyle headingLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
    height: 1.2,
  );

  static const TextStyle headingMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static const TextStyle headingSmall = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.black87,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 15,
    color: Colors.black87,
    height: 1.6,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    color: Colors.black87,
    height: 1.4,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    color: Colors.black87,
  );

  static TextStyle bodyMediumGrey = TextStyle(
    fontSize: 14,
    color: Colors.grey.shade700,
    height: 1.4,
  );

  static TextStyle bodySmallGrey = TextStyle(
    fontSize: 13,
    color: Colors.grey.shade700,
    fontWeight: FontWeight.w500,
  );

  static TextStyle bodySmallGreyLight = TextStyle(
    fontSize: 12,
    color: Colors.grey.shade600,
    fontWeight: FontWeight.w500,
  );

  // Card Styles
  static BoxDecoration cardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(radiusM),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.08),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  static BoxDecoration cardDecorationElevation = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(radiusM),
  );

  static BoxDecoration infoCardDecoration(Color accentColor) {
    return BoxDecoration(
      color: accentColor.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(radiusM),
      border: Border.all(
        color: accentColor.withValues(alpha: 0.3),
        width: 1,
      ),
    );
  }

  static BoxDecoration descriptionCardDecoration = BoxDecoration(
    color: Colors.grey.shade50,
    borderRadius: BorderRadius.circular(radiusM),
    border: Border.all(
      color: Colors.grey.shade200,
      width: 1,
    ),
  );

  // Sizes
  static const double accentBarWidth = 4.0;
  static const double accentBarHeight = 60.0;
  static const double headerHeight = 200.0;
  static const double iconSizeS = 18.0;
  static const double iconSizeM = 20.0;
  static const double iconSizeL = 24.0;
  static const double iconSizeXL = 64.0;
  static const double badgeHeight = 28.0;
  static const double scrollThreshold = 100.0;

  // Padding
  static const EdgeInsets paddingXS = EdgeInsets.all(spacingXS);
  static const EdgeInsets paddingS = EdgeInsets.all(spacingS);
  static const EdgeInsets paddingM = EdgeInsets.all(spacingM);
  static const EdgeInsets paddingL = EdgeInsets.all(spacingL);
  static const EdgeInsets paddingXL = EdgeInsets.all(spacingXL);
  static const EdgeInsets paddingXXL = EdgeInsets.all(spacingXXL);

  static const EdgeInsets paddingHorizontalM = EdgeInsets.symmetric(horizontal: spacingM);
  static const EdgeInsets paddingHorizontalL = EdgeInsets.symmetric(horizontal: spacingL);
  static const EdgeInsets paddingHorizontalXL = EdgeInsets.symmetric(horizontal: spacingXL);
  static const EdgeInsets paddingVerticalS = EdgeInsets.symmetric(vertical: spacingS);
  static const EdgeInsets paddingVerticalM = EdgeInsets.symmetric(vertical: spacingM);
  static const EdgeInsets paddingVerticalL = EdgeInsets.symmetric(vertical: spacingL);

  // Margins
  static const EdgeInsets marginBottomS = EdgeInsets.only(bottom: spacingS);
  static const EdgeInsets marginBottomM = EdgeInsets.only(bottom: spacingM);
  static const EdgeInsets marginBottomL = EdgeInsets.only(bottom: spacingL);
}

