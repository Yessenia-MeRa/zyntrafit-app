import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Necesario para controlar el parche de navegación
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:zyntra_fit/l10n/app_localizations.dart';
import 'constants/app_colors.dart';
import 'screens/splash_screen.dart';

void main() {

  WidgetsFlutterBinding.ensureInitialized();
  

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    systemNavigationBarColor: Colors.transparent,
    statusBarColor: Colors.transparent,
  ));
  

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  
  runApp(const ZyntraFitApp());
}

class ZyntraFitApp extends StatelessWidget {
  const ZyntraFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZyntraFit',
      
      
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'), 
        Locale('es'), 
      ],
      
      
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          secondary: AppColors.blue,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff0F172A),
        cardColor: const Color(0xff1E293B),
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          surface: Color(0xff1E293B),
        ),
      ),
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}