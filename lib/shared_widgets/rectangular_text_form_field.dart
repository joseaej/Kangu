import 'package:flutter/material.dart';
import 'package:kangu/app/theme.dart';

TextFormField rectangularTextField({
  required TextEditingController controller,
  String label = "Correo electronico",
  String hintText = "Correo electronico",
  IconData prefixIcon = Icons.email,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: TextInputType.emailAddress,
    obscureText: false,
    decoration: InputDecoration(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(color: AppTheme.primaryAppColor, width: 1.0),
      ),
      labelText: label,
      hintText: hintText,
      prefixIcon: Icon(prefixIcon),
    ),
  );
}

class RectangularPasswordTextFormField extends StatefulWidget {
  final TextEditingController controller;

  const RectangularPasswordTextFormField({
    super.key,
    required this.controller,
    obscureText,
  });

  @override
  State<RectangularPasswordTextFormField> createState() =>
      _RectangularPasswordTextFormFieldState();
}

class _RectangularPasswordTextFormFieldState
    extends State<RectangularPasswordTextFormField> {
  Icon iconPrefix = Icon(Icons.visibility);
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: AppTheme.primaryAppColor, width: 1.0),
        ),
        labelText: 'Contraseña',
        hintText: 'Contraseña',
        prefixIcon: const Icon(Icons.lock),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              obscureText = !obscureText;
              if (obscureText) {
                iconPrefix = Icon(Icons.visibility);
              } else {
                iconPrefix = Icon(Icons.visibility_off);
              }
            });
          },
          icon: iconPrefix,
        ),
      ),
    );
  }
}
