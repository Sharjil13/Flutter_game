import 'package:flutter/material.dart';
import 'package:game_app/Page/HomePage.dart';
import 'package:game_app/Page/LoginPage.dart';
import 'package:game_app/Page/SignupPage.dart';
import 'package:game_app/Page/VerifyPage.dart';
import 'package:game_app/Page/WelcomePage.dart';
import 'package:game_app/utils/Routes_name.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.home:
        return MaterialPageRoute(builder: (context) => HomePage());
      case RouteName.login:
        return MaterialPageRoute(builder: (context) => LoginPage());
      case RouteName.welcome:
        return MaterialPageRoute(builder: (context) => WelcomePage());
      case RouteName.signup:
        return MaterialPageRoute(builder: (context) => SignupPage());
      case RouteName.verify:
        final arguments = settings.arguments as Map<String, dynamic>? ?? {};
        return MaterialPageRoute(
          builder: (context) =>
              VerifyPage(data: arguments), // Use named parameter
        );
      default:
        return MaterialPageRoute(builder: (context) => LoginPage());
    }
  }
}
