import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/auth/splash_screen.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:food_delivery/constance.dart';
// import 'package:food_delivery/generated/l10n.dart';


// import 'package:food_delivery/screens/splash_screen.dart';

void main()async {
    WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp( 
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path:translations, // <-- change the path of the translation files 
      fallbackLocale: Locale('en'),
      saveLocale: true,
      child: MyApp()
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
    home: SplashScreen());
  }
}
