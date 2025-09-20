import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class inputField extends StatefulWidget {
  final String hint;
  final icon;
  final bool obscureText;
  final keyboard_style;
  final String formControlName;
  const inputField({
    super.key,
    required this.hint,
    required this.icon,
    required this.formControlName,
    this.keyboard_style = TextInputType.text,
    this.obscureText = false,
  });

  @override
  State<inputField> createState() => _inputFieldState();
}

class _inputFieldState extends State<inputField> {
  @override
  Widget build(BuildContext context) {
    return ReactiveTextField<String>(
      formControlName: widget.formControlName,
      style: TextStyle(color: Color(0xFF9e9e9e)),
      obscureText: widget.obscureText,
      keyboardType: widget.keyboard_style,
      obscuringCharacter: '*',
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixIcon: Icon(widget.icon),
        fillColor: Color(0xff1f222a),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Color(0xff1f222a), width: 2.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Color(0xff1f222a), width: 2.0),
        ),
      ),
    );
  }
}
