import 'package:to_do_flutter/app/core/routes/constants_routes.dart';
import 'package:to_do_flutter/app/presentation/home/pages/home_page.dart';
import 'package:to_do_flutter/app/presentation/splash/pages/splash_page.dart';

class AppRouter {
  static final routes = {
    SPLASH_ROUTE: (context) => const SplashPage(),
    HOME_ROUTE: (context) => const HomePage(),
  };
}
