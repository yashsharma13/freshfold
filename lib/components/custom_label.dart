import 'package:flutter/material.dart';

class CustomLabel extends StatelessWidget {
  final String text;

  const CustomLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16.03,
        fontWeight: FontWeight.w500,
        fontFamily: 'Plus Jakarta Sans',
        color: Colors.black,
      ),
    );
  }
}
