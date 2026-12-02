import 'package:flutter/material.dart';

class GLoginButton extends StatelessWidget {
  const GLoginButton({
    super.key,
    this.onTap,
    required this.buttonText,
    required this.icon,
  });
  final String buttonText;
  final String icon;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: .symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: .circular(15),
          border: .all(color: outlineVariant, width: 2),
          color: surface,
        ),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .center,
          children: [
            SizedBox(
              child: Row(
                children: [
                  Container(
                    padding: .all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: .circular(50),
                    ),
                    child: Image.asset(
                      icon,
                      width: 20,
                      height: 20,
                      fit: .cover,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    buttonText,
                    style: TextStyle(color: onSurface, fontSize: 16),
                  ),
                ],
              ),
            ),

            Icon(Icons.chevron_right, color: onSurface),
          ],
        ),
      ),
    );
  }
}
