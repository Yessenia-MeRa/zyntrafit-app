// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get healthDashboard => 'Panel de Salud';

  @override
  String get bodyData => 'Datos Corporales';

  @override
  String get calculateBmi => 'Calcular IMC';

  @override
  String get validInputError => 'Por favor ingresa datos válidos';

  @override
  String get weightHint => 'Peso (kg)';

  @override
  String get heightHint => 'Altura (cm)';

  @override
  String get ageHint => 'Edad';

  @override
  String get male => 'Hombre';

  @override
  String get female => 'Mujer';
}
