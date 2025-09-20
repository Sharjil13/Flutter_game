import 'package:flutter/material.dart';
import 'package:game_app/component/MainLayout.dart';
import 'package:game_app/utils/Routes_name.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  @override
  void initState() {
    super.initState();
    // 👇 Create controller that runs forever
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(); // keep spinning
    _goToNextPage();
  }

  void _goToNextPage() {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushNamed(context, RouteName.welcome);
    });
  }

  Widget build(BuildContext context) {
    return MainLayout(
      child: Column(
        children: [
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
          SizedBox(height: MediaQuery.of(context).size.height * 0.5),
          Center(
            child: RotationTransition(
              turns: AlwaysStoppedAnimation(45 / 360),
              child: RotationTransition(
                turns: _controller,
                child: Image(image: AssetImage("assets/images/Frame.png")),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
