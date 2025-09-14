import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(color: Color(0x70212121), thickness: 1.2),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            "Or",
            style: TextStyle(fontSize: 14.56, color: Color(0xFF444444)),
          ),
        ),
        const Expanded(
          child: Divider(color: Color(0x70212121), thickness: 1.2),
        ),
      ],
    );
  }
}
