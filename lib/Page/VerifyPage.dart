import 'package:flutter/material.dart';
import 'package:game_app/component/MainLayout.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyPage extends StatefulWidget {
  final Map<String, dynamic> data;
  const VerifyPage({super.key, required this.data});

  @override
  State<VerifyPage> createState() => _VerifyPageState();
}

class _VerifyPageState extends State<VerifyPage> {
  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Column(
        children: [
          // Main Line
          Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(top: 30, left: 10),
            child: Text(
              "Check Your Inbox",
              style: TextStyle(
                fontSize: 40,
                fontFamily: "Rubik Medium",
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // Sub Line
          Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(left: 10),
            child: Text(
              "we have sent you a verification code by email",
              style: TextStyle(
                fontSize: 17,
                fontFamily: "Rubik Regular",
                color: Colors.white,
              ),
            ),
          ),
          // My Email
          Container(
            alignment: Alignment.center,

            margin: EdgeInsets.only(
              top: MediaQuery.of(context).size.height * 0.09,
              bottom: MediaQuery.of(context).size.height * 0.09,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.edit, size: 30, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "${widget.data['email']}",
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: "Rubik Regular",
                    color: Color(0xff9E01B7),
                  ),
                ),
              ],
            ),
          ),

          // Verification Code
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.7,
            child: PinCodeTextField(
              appContext: context,
              length: 4,
              obscureText: false,
              animationType: AnimationType.fade,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12),
                fieldHeight: 70,
                fieldWidth: 60,
                activeFillColor: Color(0xff47027C),
                inactiveFillColor: Color(0xff47027C),
                selectedFillColor: Color(0xff47027C),
                activeColor: Color(0xffF7B124),
                selectedColor: Color(0xffF7B124),
                inactiveColor: Color(0xffF7B124),
              ),
              cursorColor: Colors.black,
              animationDuration: const Duration(milliseconds: 300),
              enableActiveFill: true,
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),

              onChanged: (value) {
                print(value);
              },
              onCompleted: (value) => print(value),
            ),
          ),

          // Resend Button Button
          Container(
            margin: EdgeInsets.only(top: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: BorderSide(width: 2, color: Color(0xffF7B124)),
                ),
                backgroundColor: Color(0xff47027C),
                minimumSize: Size(MediaQuery.of(context).size.width * 0.7, 50),
              ),
              child: Text(
                "Resend Code",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "Rubik Medium",
                  color: Colors.white,
                ),
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}
