import 'package:flutter/material.dart';
import '../../config/colors.dart';

enum OliveButtonStyle { primary, secondary, outline }

class OliveButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final OliveButtonStyle style;
  final bool isFullWidth;
  final bool isLoading;

  const OliveButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.style = OliveButtonStyle.primary,
    this.isFullWidth = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color foregroundColor;
    BorderSide borderSide = BorderSide.none;

    switch (style) {
      case OliveButtonStyle.primary:
        backgroundColor = OliveColors.primary;
        foregroundColor = Colors.white;
        break;
      case OliveButtonStyle.secondary:
        backgroundColor = Colors.white;
        foregroundColor = OliveColors.primary;
        break;
      case OliveButtonStyle.outline:
        backgroundColor = Colors.transparent;
        foregroundColor = OliveColors.primary;
        borderSide = const BorderSide(color: Color(0xFF1B4332));
        break;
    }

    final buttonContent = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading)
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
            ),
          )
        else ...[
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Work Sans',
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: foregroundColor,
            ),
          ),
          if (icon != null) ...[
            const SizedBox(width: 8),
            Icon(icon, size: 20, color: foregroundColor),
          ],
        ],
      ],
    );

    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      elevation: style == OliveButtonStyle.outline ? 0 : 2,
      shadowColor: Colors.black26,
      minimumSize: Size(isFullWidth ? double.infinity : 0, 48),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: borderSide,
      ),
    );

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: buttonStyle,
      child: buttonContent,
    );
  }
}
