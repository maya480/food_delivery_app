import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/auth/launching/splash_screen.dart';
import 'package:food_delivery/auth/auth/launching/welcome_screen.dart';
import 'package:food_delivery/auth/auth/logIn_screen.dart' show LoginScreen;
// import 'package:food_delivery/auth/auth/lunching/welcome_screen.dart';
import 'package:food_delivery/auth/auth/onBoarding/onBoarding_screen.dart';
// import 'package:food_delivery/auth/auth/onBoarding/onBoarding_screen2.dart';
import 'package:food_delivery/auth/auth/signUp_screen.dart' show SignupScreen;
// import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:food_delivery/constance.dart';
import 'package:food_delivery/core/responsive/responsive_wrapper.dart';
// import 'package:food_delivery/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: translations, // <-- change the path of the translation files
      fallbackLocale: Locale('en'),
      saveLocale: true,
      child: MyApp(),
    ),
  );
  const MyApp();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return ResponsiveWrapper(
          mobile: child!,
          desktop: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 1200),
              child: child,
            ),
          ),
          tablet: child,
        );
      },
      home: SplashScreen(),
      initialRoute: '/',
      routes: {
        '/welcome': (context) => WelcomeScreen(),
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/onboarding': (context) => OnboardingScreen(),
        // '/onboarding2': (context) => OnboardingScreen2(),
      },
    );
  }
}
