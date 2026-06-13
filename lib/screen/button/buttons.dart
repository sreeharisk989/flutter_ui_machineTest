import 'package:flutter/material.dart';

class ButtonSignUp extends StatelessWidget {
  double? width;
  double? height;
  Color? color;
  String? buttonName;
  VoidCallback? onTap;
  ButtonSignUp({
    required this.color,
    this.width,
    this.height,
    this.buttonName,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,

        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Text(
            '$buttonName',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
