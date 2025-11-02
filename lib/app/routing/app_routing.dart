import 'package:go_router/go_router.dart';
import 'package:kangu/features/auth/login_page.dart';
import 'package:kangu/features/auth/register_page.dart';
import 'package:kangu/features/onboard/welcome_page.dart';

GoRouter rountingConfig() {
  return GoRouter(
    initialLocation: "/register",
    routes: [
      GoRoute(
        path: "/",
        builder: (context, state) {
          return WelcomePage();
        },
      ),
      GoRoute(
        path: "/login",
        builder: (context, state) {
          return LoginPage();
        },
      ),
      GoRoute(
        path: "/register",
        builder: (context, state) {
          return RegisterPage();
        },
      ),
    ],
  );
}
