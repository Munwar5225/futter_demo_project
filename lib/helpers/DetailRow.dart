import 'package:flutter/material.dart';

class DetailRow extends StatelessWidget {
  final String label;
  final dynamic value; // can be String or Widget

  const DetailRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label: ",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        Expanded(
          child: value is String
              ? Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 16,
              color: Colors.black,
            ),
          )
              : value, // if it's a widget, just render it
        ),
      ],
    );
  }
}
