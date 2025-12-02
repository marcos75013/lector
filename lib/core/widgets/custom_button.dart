import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final Color color;
  final VoidCallback onPressed;
  final String? tooltip;

  const CustomButton({
    super.key,
    this.text,
    this.icon,
    required this.color,
    required this.onPressed,
    this.tooltip,
  }) : assert(
  (text != null) || (icon != null),
  'Le bouton doit avoir un texte ou une icône',
  );

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip ?? text ?? "",
      child: SizedBox(
        width: double.infinity,
        height: 40,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: onPressed,
          child: icon != null
              ? Icon(icon, size: 30)
              : Text(
            text ?? "",
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
