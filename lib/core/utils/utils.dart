import 'package:grocify/core/utils/severity_color.dart';

SeverityLevel getSeverityLevel({required String priority}) {
  return SeverityLevel.values.firstWhere(
    (level) => level.name == priority.toLowerCase(),
    orElse: () => SeverityLevel.low,
  );
}

double calculateCompletionRate({required int completed, required int pending}) {
  final int total = completed + pending;
  if (total <= 0) {
    return 0.0;
  }
  return (completed / total).clamp(0.0, 1.0).toDouble();
}
