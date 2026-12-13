import 'package:flutter/material.dart';

class GTextFormField extends StatelessWidget {
  const GTextFormField({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.prefixIcon,
    required this.controller,
    required this.validator,
  });
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final IconData prefixIcon;
  final Function(String, String?) validator;

  @override
  Widget build(BuildContext context) {
    final borderColor = Theme.of(context).colorScheme.outlineVariant;
    final backgroundColor = Theme.of(
      context,
    ).colorScheme.outlineVariant.withValues(alpha: 0.6);
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Padding(
      padding: .symmetric(vertical: 12),
      child: DefaultTextStyle(
        style: TextStyle(color: onSurface),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(labelText),
            SizedBox(height: 8),
            TextFormField(
              controller: controller,
              validator: (value) => validator(labelText, value),
              style: TextStyle(color: onSurface),
              decoration: InputDecoration(
                // labelText: labelText,
                hintText: hintText,
                hintStyle: TextStyle(fontWeight: .w200),
                prefixIcon: Icon(prefixIcon, size: 18),
                focusedBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: borderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: .circular(16),
                  borderSide: BorderSide(color: borderColor),
                ),
                filled: true,
                fillColor: backgroundColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
