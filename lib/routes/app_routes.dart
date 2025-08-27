import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:my_app/modules/home/home_binding.dart';
import 'package:my_app/modules/home/home_view.dart';
import 'package:my_app/modules/login/login_binding.dart';
import 'package:my_app/modules/login/login_view.dart';
import 'package:my_app/modules/profile/profile_binding.dart';
import 'package:my_app/modules/profile/profile_view.dart';
import 'package:my_app/modules/splash/splash_binding.dart';
import 'package:my_app/modules/splash/splash_view.dart';

class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const profile = '/profile';
  static const splash = '/splash';

  static final routes = [
    GetPage(name: login, page: () => LoginView(), binding: LoginBinding()),
    GetPage(name: home, page: () => HomeView(), binding: HomeBinding()),
    GetPage(name: profile, page: () => ProfileView(), binding: ProfileBinding()),
    GetPage(name: splash, page: () => SplashView(), binding: SplashBinding()),
  ];
}
