import 'package:flutter/material.dart';
import 'package:one/utills/routes/routes_name.dart';
import 'package:one/view/compaint/complain_screen.dart';
import 'package:one/view/damage/damage_screen.dart';
import 'package:one/view/damage/submit_damage_screen.dart';
import 'package:one/view/home/home_screen.dart';
import 'package:one/view/home/widget/bottom_navigation.dart';
import 'package:one/view/compaint/submit_compain_screen.dart';
import 'package:one/view/laundry/laundry_screen.dart';
import 'package:one/view/laundry/request_laundry_screen.dart';
import 'package:one/view/login_screen.dart';
import 'package:one/view/splash_screen.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.login:
        return MaterialPageRoute(builder: (BuildContext context) => const LoginPage());
      case RoutesName.customBNavigation:
        return MaterialPageRoute(builder: (BuildContext context) => const CustomBottomNavigation());
      case RoutesName.home:
        return MaterialPageRoute(builder: (BuildContext context) => const HomeScreen());
      case RoutesName.splash:
        return MaterialPageRoute(builder: (BuildContext context) => const SplashScreen());
      case RoutesName.laundry:
        return MaterialPageRoute(builder: (BuildContext context) => const LaundryScreen());
      case RoutesName.requestLaundry:
        return MaterialPageRoute(builder: (BuildContext context) => const RequestLaundryScreen());
      case RoutesName.complaint:
        return MaterialPageRoute(builder: (BuildContext context) => const ComplaintScreen());
      case RoutesName.submitCompaint:
        return MaterialPageRoute(builder: (BuildContext context) => const SubmitComplaint());
      case RoutesName.damage:
        return MaterialPageRoute(builder: (BuildContext context) => const DamageScreen());
      case RoutesName.submitDamage:
        return MaterialPageRoute(builder: (BuildContext context) => const SubmitDamage());

      default:
        return MaterialPageRoute(builder: (_) {
          return const Scaffold(
            body: Center(
              child: Text("No Routes are defined"),
            ),
          );
        });
    }
  }
}
