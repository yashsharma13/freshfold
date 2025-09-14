import 'package:flutter/material.dart';

class BottomTextSwitchAuth extends StatelessWidget {
  final String text;
  final String actionLabel;
  final VoidCallback onTap;

  const BottomTextSwitchAuth({
    super.key,
    required this.text,
    required this.actionLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(
            actionLabel,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF3B68BF),
            ),
          ),
        ),
      ],
    );
  }
}
