import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/auth/auth/cart/cart_screen.dart';
// import 'package:food_delivery/auth/auth/cart/cheakout.dart';
import 'package:food_delivery/auth/auth/cart/payment.dart';
import 'package:food_delivery/auth/auth/cart/sucsses_cart.dart';
import 'package:food_delivery/auth/auth/cart/track.dart';
// import 'package:food_delivery/auth/auth/cart/track.dart';
import 'package:food_delivery/auth/auth/countent%20us/FAQ_screen.dart';
import 'package:food_delivery/auth/auth/countent%20us/countent_us.dart';
import 'package:food_delivery/auth/auth/delivery/add_new_addresses.dart';
import 'package:food_delivery/auth/auth/delivery/delivery_addresses.dart';
import 'package:food_delivery/auth/auth/home/home_screen.dart';
import 'package:food_delivery/auth/auth/my%20order/cancelled_order_screen.dart';
import 'package:food_delivery/auth/auth/my%20order/leave_review.dart';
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
import 'package:food_delivery/auth/auth/payment/add_card.dart';
import 'package:food_delivery/auth/auth/payment/payment_screen.dart';
import 'package:food_delivery/auth/auth/search/search_screen.dart';
import 'package:food_delivery/auth/auth/set%20your%20fingerprint/set_fingerprint.dart';
import 'package:food_delivery/auth/auth/setting/delete_accaount.dart';
import 'package:food_delivery/auth/auth/setting/notifecation_setting.dart';
import 'package:food_delivery/auth/auth/setting/password_setting.dart';
import 'package:food_delivery/auth/auth/setting/setting_screen.dart';

import 'package:food_delivery/auth/auth/sign%20Up/signUp_screen.dart'
    show SignupScreen;
import 'package:food_delivery/auth/auth/home/my_profile.dart';
import 'package:food_delivery/auth/auth/search/detail_filter.dart';
import 'package:food_delivery/auth/widget/custom_main_scaffold.dart';

import 'package:food_delivery/constance.dart';
// import 'package:food_delivery/core/animated_cancel_icon.dart';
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
        '/cancelorderscreen': (context) => CancelledOrderScreen(),
        '/successscreen': (context) => SplashScreen(),
        '/leaveareviewscreen': (context) =>
            LeaveReview(itemImage: "", itemName: ""),
        '/customMainScaffold': (context) =>
            CustomMainScaffold(appbarTitle: '', child: Container()),
        '/myprofile': (context) => MyProfile(),
        '/deliveryaddresses': (context) => DeliveryAddresses(),
        '/addnewadresses': (context) => AddNewAddresses(),
        '/paymentscreen': (context) => PaymentScreen(),
        '/addcard': (context) => AddCard(),
        '/countentus': (context) => CountentUs(),
        '/faqscreen': (context) => FaqScreen(),
        '/settingscreen': (context) => SettingScreen(),
        '/notifecationsetting': (context) => NotifecationSetting(),
        '/passwordsetting': (context) => PasswordSetting(),
        '/deleteaccount': (context) => DeleteAccaount(),
        '/cartscreen': (context) => CartScreen(),
        '/payment': (context) => Payment(),
        '/sucssescart': (context) => SucssesCart(),
        '/track': (context) => Track(),

        // '/filter': (context) => DetailFilter(),
        '/search': (context) => SearchScreen(),

        // 'animatedcancelicon': (context) => AnimatedCancelIcon(),

        // '/profilescreen':(context)=>ProfileScreen(),
      },
    );
  }
}
