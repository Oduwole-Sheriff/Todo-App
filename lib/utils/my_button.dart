import 'package:flutter/material.dart';

class MyButton extends StatelessWidget{
  final String text;
  final Color? buttonColor;
  final Color? textColor;
  final VoidCallback onPress;

  const MyButton ({
    super.key,
    required this.text,
    required this.onPress,
    required this.buttonColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    
    return MaterialButton(
      onPressed: onPress,
      color: buttonColor ?? Theme.of(context).primaryColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Text(
        text,
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}