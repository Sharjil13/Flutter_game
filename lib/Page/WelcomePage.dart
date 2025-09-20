import 'package:flutter/material.dart';
import 'package:game_app/component/MainLayout.dart';
import 'package:game_app/utils/Routes_name.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  void initState() {
    super.initState();
    _goToNextPage();
  }

  void _goToNextPage() {
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushNamed(context, RouteName.login);
    });
  }

  Widget build(BuildContext context) {
    return MainLayout(
      child: Column(
        children: [
          Image(
            image: AssetImage("assets/images/image_4.png"),
            width: MediaQuery.of(context).size.width,
          ),
          Text(
            "Welcome to 👋",
            style: TextStyle(
              color: Colors.white,
              fontSize: 50,
              fontFamily: "Rubik Medium",
              fontWeight: FontWeight.bold,
              height: -0.1,
            ),
          ),
          Center(
            child: Text(
              "Maelstore27",
              style: TextStyle(
                fontSize: 60,
                fontFamily: "Rubik Medium",
                fontWeight: FontWeight.bold,
                foreground: Paint()
                  ..shader = LinearGradient(
                    colors: [Color(0xFF14E585), Color(0xFF9E01B7)],
                  ).createShader(Rect.fromLTWH(0.0, 0.0, 500.0, 100.0)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
