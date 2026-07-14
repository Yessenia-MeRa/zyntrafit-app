// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get healthDashboard => 'Health Dashboard';

  @override
  String get bodyData => 'Body Data';

  @override
  String get calculateBmi => 'Calculate BMI';

  @override
  String get validInputError => 'Please enter a valid weight and height';

  @override
  String get weightHint => 'Weight (kg)';

  @override
  String get heightHint => 'Height (cm)';

  @override
  String get ageHint => 'Age';

  @override
  String get male => 'Male';

  @override
  String get female => 'Female';
}
