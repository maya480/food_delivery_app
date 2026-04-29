import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/screen/cart/cart_screen.dart';
// import 'package:food_delivery/auth/auth/cart/cheakout.dart';
import 'package:food_delivery/screen/cart/payment.dart';
import 'package:food_delivery/screen/cart/sucsses_cart.dart';
import 'package:food_delivery/screen/cart/track.dart';
// import 'package:food_delivery/auth/auth/cart/track.dart';
import 'package:food_delivery/screen/countent%20us/FAQ_screen.dart';
import 'package:food_delivery/screen/countent%20us/countent_us.dart';
import 'package:food_delivery/screen/delivery/add_new_addresses.dart';
import 'package:food_delivery/screen/delivery/delivery_addresses.dart';
import 'package:food_delivery/screen/home/home_screen.dart';
import 'package:food_delivery/screen/my%20order/cancelled_order_screen.dart';
import 'package:food_delivery/screen/my%20order/leave_review.dart';
import 'package:food_delivery/screen/my%20order/my_order_%20comleted_screen.dart';
import 'package:food_delivery/screen/my%20order/my_order_active_screen.dart';
import 'package:food_delivery/screen/my%20order/my_order_cancelled_screen.dart';
import 'package:food_delivery/screen/my%20order/my_order_screen.dart';
import 'package:food_delivery/screen/launching/splash_screen.dart';

import 'package:food_delivery/screen/launching/welcome_screen.dart';
import 'package:food_delivery/screen/log%20In/logIn_screen.dart'
    show LoginScreen;
import 'package:food_delivery/screen/log%20In/set_password.dart';

import 'package:food_delivery/screen/onBoarding/onBoarding_screen.dart';
import 'package:food_delivery/screen/payment/add_card.dart';
import 'package:food_delivery/screen/payment/payment_screen.dart';
import 'package:food_delivery/screen/search/search_screen.dart';
import 'package:food_delivery/screen/set%20your%20fingerprint/set_fingerprint.dart';
import 'package:food_delivery/screen/setting/delete_accaount.dart';
import 'package:food_delivery/screen/setting/notifecation_setting.dart';
import 'package:food_delivery/screen/setting/password_setting.dart';
import 'package:food_delivery/screen/setting/setting_screen.dart';

import 'package:food_delivery/screen/sign%20Up/signUp_screen.dart'
    show SignupScreen;
import 'package:food_delivery/screen/home/my_profile.dart';
import 'package:food_delivery/widget/custom_main_scaffold.dart';

import 'package:food_delivery/core/constance.dart';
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
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: translations, // <-- change the path of the translation files
      fallbackLocale: const Locale('en'),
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
              constraints: const BoxConstraints(maxWidth: 1200),
              child: child,
            ),
          ),
          tablet: child,
        );
      },
      home: widget.seenOnboarding ? const HomeScreen() : const OnboardingScreen(),
      initialRoute: '/',
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/setpassword': (context) => const SetPassword(),
        '/setfingerprint': (context) => const SetFingerprint(),
        '/homescreen': (context) => const HomeScreen(),
        '/myorderscreen': (context) => const MyOrderScreen(),
        '/myorderactivescreen': (context) => const MyOrderActiveScreen(),
        '/myordercompletedscreen': (context) => const MyOrdercomletedScreen(),
        '/myordercancelledscreen': (context) => const MyOrderCancelledScreen(),
        '/cancelorderscreen': (context) => const CancelledOrderScreen(),
        '/successscreen': (context) => const SplashScreen(),
        '/leaveareviewscreen': (context) =>
            const LeaveReview(itemImage: "", itemName: ""),
        '/customMainScaffold': (context) =>
            CustomMainScaffold(appbarTitle: '',childs: Container(), child: Container(),),
        '/myprofile': (context) => const MyProfile(),
        '/deliveryaddresses': (context) => DeliveryAddresses(),
        '/addnewadresses': (context) => const AddNewAddresses(),
        '/paymentscreen': (context) => const PaymentScreen(),
        '/addcard': (context) => const AddCard(),
        '/countentus': (context) => const CountentUs(),
        '/faqscreen': (context) => const FaqScreen(),
        '/settingscreen': (context) => SettingScreen(),
        '/notifecationsetting': (context) => const NotifecationSetting(),
        '/passwordsetting': (context) => const PasswordSetting(),
        '/deleteaccount': (context) => const DeleteAccaount(),
        '/cartscreen': (context) => const CartScreen(),
        '/payment': (context) => const Payment(),
        '/sucssescart': (context) => const SucssesCart(),
        '/track': (context) => const Track(),

        // '/filter': (context) => DetailFilter(),
        '/search': (context) => const SearchScreen(),

        // 'animatedcancelicon': (context) => AnimatedCancelIcon(),

        // '/profilescreen':(context)=>ProfileScreen(),
      },
    );
  }
}
