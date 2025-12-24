// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Titan Group Demo';

  @override
  String get servicesTitle => 'Titan Group Services';

  @override
  String get loadingServices => 'Loading services...';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get noServicesAvailable => 'No services available';

  @override
  String serverError(int statusCode) {
    return 'Server error: $statusCode';
  }

  @override
  String get responseParsingFailed => 'Response parsing failed';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get invalidServiceModelFormat => 'Invalid ServiceModel format';
}
