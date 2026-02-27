import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/auth/home/home_screen.dart';
import 'package:food_delivery/auth/auth/my%20order/my_order_%20comleted_screen.dart';
import 'package:food_delivery/auth/auth/my%20order/my_order_active_screen.dart';
import 'package:food_delivery/auth/auth/my%20order/my_order_cancelled_screen.dart';
import 'package:food_delivery/auth/auth/my%20order/my_order_screen.dart';
import 'package:food_delivery/auth/auth/launching/splash_screen.dart';

import 'package:food_delivery/auth/auth/launching/welcome_screen.dart';
import 'package:food_delivery/auth/auth/log%20In/logIn_screen.dart'
    show LoginScreen;
import 'package:food_delivery/auth/auth/log%20In/set_password.dart';

import 'package:food_delivery/auth/auth/onBoarding/onBoarding_screen.dart';
import 'package:food_delivery/auth/auth/set%20your%20fingerprint/set_fingerprint.dart';

import 'package:food_delivery/auth/auth/sign%20Up/signUp_screen.dart'
    show SignupScreen;

import 'package:food_delivery/constance.dart';
import 'package:food_delivery/core/responsive/responsive_wrapper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool seenOnboarding = prefs.getBool('seenOnboarding') ?? false;
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: translations, // <-- change the path of the translation files
      fallbackLocale: Locale('en'),
      saveLocale: true,
      child: MyApp(seenOnboarding: seenOnboarding),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.seenOnboarding});

  final bool seenOnboarding;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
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
      home: widget.seenOnboarding ? SplashScreen() : OnboardingScreen(),
      initialRoute: '/',
      routes: {
        '/welcome': (context) => WelcomeScreen(),
        '/login': (context) => LoginScreen(),
        '/signup': (context) => SignupScreen(),
        '/onboarding': (context) => OnboardingScreen(),
        '/setpassword': (context) => SetPassword(),
        '/setfingerprint': (context) => SetFingerprint(),
        '/homescreen': (context) => HomeScreen(),
        '/myorderscreen': (context) => MyOrderScreen(),
        '/myorderactivescreen': (context) => MyOrderActiveScreen(),
        '/myordercompletedscreen': (context) => MyOrdercomletedScreen(),
        '/myordercancelledscreen': (context) => MyOrderCancelledScreen(),

        // '/profilescreen':(context)=>ProfileScreen(),
      },
    );
  }
}
