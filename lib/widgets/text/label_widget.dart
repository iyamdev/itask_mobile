import 'package:flutter/material.dart';

class LabelWidget extends StatelessWidget {
  final String label;
  final bool isRequired;
  final bool smallLabel;
  final bool bold;
  const LabelWidget({
    Key? key,
    required this.label,
    this.isRequired = false,
    this.smallLabel = false,
    this.bold = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          textAlign: TextAlign.start,
          style: TextStyle(
            fontSize: smallLabel ? 12 : 16,
            color: Colors.black,
            fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        if (isRequired)
          Text(
            '*',
            textAlign: TextAlign.start,
            style: TextStyle(
              fontSize: smallLabel ? 12 : 16,
              color: Colors.red,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}
