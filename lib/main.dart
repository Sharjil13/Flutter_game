import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:game_app/utils/Router.dart';
import 'package:game_app/utils/routes_name.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WakelockPlus.enable();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xff15172b),
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(SafeArea(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xff15172b),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff15172b),
          iconTheme: IconThemeData(color: Color(0xFF14E585)),
        ),
      ),
      initialRoute: RouteName.home,
      onGenerateRoute: Routes.generateRoute,
    );
  }
}
