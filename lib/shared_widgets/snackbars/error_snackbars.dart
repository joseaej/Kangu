import 'package:flutter/material.dart';

extension SnackBarHelper on BuildContext {
  void showErrorSnackBar(String message) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,

        padding: EdgeInsets.zero,
        margin: const EdgeInsets.only(bottom: 20.0, left: 16.0, right: 16.0),
        content: _CustomSnackbarContent(
          title: "Ha ocurrido un error",
          message: message,

          backgroundColor: Colors.red.shade700,
          icon: Icons.error_outline_rounded,
        ),
      ),
    );
  }

  void showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.only(bottom: 20.0, left: 16.0, right: 16.0),
        content: _CustomSnackbarContent(
          title: "¡Éxito!",
          message: message,

          backgroundColor: Colors.green.shade700,
          icon: Icons.check_circle_outline_rounded,
        ),
      ),
    );
  }
}

class _CustomSnackbarContent extends StatelessWidget {
  const _CustomSnackbarContent({
    Key? key,
    required this.title,
    required this.message,
    required this.backgroundColor,
    required this.icon,
  }) : super(key: key);

  final String title;
  final String message;
  final Color backgroundColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12.0),

        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            offset: Offset(0, 2),
            blurRadius: 4.0,
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(width: 12.0),

          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4.0),

                Text(
                  message,
                  style: const TextStyle(color: Colors.white, fontSize: 14.0),

                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
