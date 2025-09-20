import 'package:flutter/material.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: BackButton()),
      // drawer: Drawer(
      //   child: ListView(
      //     children: [
      //       ListTile(
      //         title: Text("Home"),
      //         onTap: () {
      //           Navigator.pushNamed(context, "/home");
      //         },
      //       ),
      //       ListTile(
      //         title: Text("Login"),
      //         onTap: () {
      //           Navigator.pushNamed(context, "/login");
      //         },
      //       ),
      //     ],
      //   ),
      // ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: IntrinsicHeight(child: child),
          ),
        ),
      ),
    );
  }
}
