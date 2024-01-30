import 'package:flutter/material.dart';

class FormButtonWidget extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  final bool isLoading;
  final IconData? icon;
  const FormButtonWidget({
    Key? key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          foregroundColor: Colors.white,
          backgroundColor:
              isLoading ? Colors.grey : Theme.of(context).colorScheme.primary,
        ),
        icon: icon == null ? const SizedBox.shrink() : Icon(icon),
        label: Text(
          isLoading ? "Loading..." : text,
        ),
      ),
    );
  }
}
