import 'package:flutter/material.dart';
import 'package:game_app/component/Button.dart';
import 'package:game_app/component/CheckBox.dart';
import 'package:game_app/component/InputField.dart';
import 'package:game_app/component/MainLayout.dart';
import 'package:game_app/utils/routes_name.dart';
import 'package:reactive_forms/reactive_forms.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final FormGroup form = FormGroup({
    'email': FormControl<String>(
      validators: [Validators.email, Validators.required],
    ),
    'password': FormControl<String>(validators: [Validators.required]),
    'confirm_password': FormControl<String>(validators: [Validators.required]),
  });

  void onSubmit() {
    print(form.value);
    Navigator.pushNamed(
      context,
      RouteName.verify,
      arguments: {'email': form.control('email').value},
    );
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
            Center(
              child: Text(
                "Create new Account",
                style: TextStyle(
                  fontSize: 30,
                  fontFamily: "Rubik Regular",
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 50),
            ReactiveForm(
              formGroup: form,
              child: Column(
                children: [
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

                  SizedBox(height: 15),
                  //Confirm Password
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.07,
                    ),
                    child: inputField(
                      formControlName: "confirm_password",
                      hint: "Confirm Password",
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
              text: "Sign Up",
              onPressed: () {
                onSubmit();
              },
            ),
            SizedBox(height: 30),

            //Footer SignUp
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: "Rubik Regular",
                    color: Colors.white,
                  ),
                ),
                InkWell(
                  onTap: () => {Navigator.pushNamed(context, RouteName.login)},
                  child: Text(
                    "Log In",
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
