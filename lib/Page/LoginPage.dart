import 'package:flutter/material.dart';
import 'package:game_app/component/Button.dart';
import 'package:game_app/component/CheckBox.dart';
import 'package:game_app/component/Divider.dart';
import 'package:game_app/component/InputField.dart';
import 'package:game_app/component/MainLayout.dart';
import 'package:game_app/utils/routes_name.dart';
import 'package:reactive_forms/reactive_forms.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final FormGroup form = FormGroup({
    'email': FormControl<String>(validators: [Validators.required]),
    'password': FormControl<String>(validators: [Validators.required]),
  });

  void onSubmit() {
    if (form.valid &&
        form.control('email').value == "abd@gmail.com" &&
        form.control('password').value == "123456") {
      print("Welcome");
    } else {
      form.markAllAsTouched();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Color(0xff15172b),
        child: Column(
          children: [
            // Name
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
            SizedBox(height: 20),
            // Account Login
            ReactiveForm(
              formGroup: form,
              child: Column(
                children: [
                  Center(
                    child: Text(
                      "Login to Your Account",
                      style: TextStyle(
                        fontSize: 30,
                        fontFamily: "Rubik Regular",
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 50),

                  //Email
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.07,
                    ),
                    child: inputField(
                      formControlName: "email",
                      keyboard_style: TextInputType.emailAddress,
                      hint: "Email",
                      icon: Icons.email,
                      obscureText: false,
                    ),
                  ),
                  SizedBox(height: 15),

                  //Password
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.07,
                    ),
                    child: inputField(
                      formControlName: "password",
                      hint: "Password",
                      icon: Icons.lock,
                      obscureText: true,
                    ),
                  ),
                  SizedBox(height: 40),
                ],
              ),
            ),

            // remember Me CheckBox
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  checkBoxComponent(),
                  Text(
                    "Remember me",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: "Rubik Regular",
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),

            //Sign IN Button
            ButtonComponent(
              text: "Sign In",
              onPressed: () {
                onSubmit();
              },
            ),
            SizedBox(height: 20),

            // Divider
            DividerComponent(text: "or continue with"),
            SizedBox(height: 20),

            // Other Option to continue
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Image.asset("assets/images/icons.png"),
                    ),
                  ),
                  SizedBox(width: 30),
                ],
              ),
            ),
            SizedBox(height: 30),

            //Footer SignUp
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Don't have an account? ",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: "Rubik Regular",
                    color: Colors.white,
                  ),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushNamed(context, RouteName.signup);
                  },
                  child: Text(
                    "Sign Up",

                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: "Rubik Regular",
                      color: Color(0xFF14E585),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
