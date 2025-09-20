import 'package:flutter/material.dart';

class checkBoxComponent extends StatefulWidget {
  const checkBoxComponent({super.key});

  @override
  State<checkBoxComponent> createState() => _checkBoxComponentState();
}

class _checkBoxComponentState extends State<checkBoxComponent> {
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return Checkbox(
      side: BorderSide(width: 2, color: Color(0xff01b763)),
      checkColor: Colors.white,
      activeColor: Color(0xff01b763),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5.0),
        side: BorderSide(width: 2, color: Color(0xff01b763)),
      ),
      value: isChecked,
      onChanged: (newValue) {
        setState(() {
          isChecked = newValue!;
        });
      },
    );
  }
}
