import 'package:grocify/core/utils/severity_color.dart';

SeverityLevel getSeverityLevel({required String priority}) {
  return SeverityLevel.values.firstWhere(
    (level) => level.name == priority.toLowerCase(),
    orElse: () => SeverityLevel.low,
  );
}
