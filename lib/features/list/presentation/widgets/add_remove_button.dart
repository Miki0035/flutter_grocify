import 'package:flutter/material.dart';

class GAddRemoveIconButton extends StatelessWidget {
  const GAddRemoveIconButton({super.key, required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final outlineVariant = Theme.of(context).colorScheme.outlineVariant;
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: .all(8),
        decoration: BoxDecoration(
          border: .all(color: outlineVariant),
          borderRadius: .circular(12),
        ),
        child: Icon(icon, color: onSurface, size: 14),
      ),
    );
  }
}
