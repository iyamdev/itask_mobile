import 'package:flutter/material.dart';

class FormButtonWidget extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  final bool isLoading;
  final IconData? icon;
  final Color? color;
  const FormButtonWidget({
    Key? key,
    required this.text,
    this.onPressed,
    this.icon,
    this.color,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ElevatedButton.icon(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          foregroundColor: Colors.white,
          backgroundColor: isLoading
              ? Colors.grey
              : (color ?? Theme.of(context).colorScheme.primary),
        ),
        icon: icon == null ? const SizedBox.shrink() : Icon(icon),
        label: Text(
          isLoading ? "Loading..." : text,
        ),
      ),
    );
  }
}
