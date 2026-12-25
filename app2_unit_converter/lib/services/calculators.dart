import '../models/course_entry.dart';

enum UnitCategory {
  temperature('Temperature'),
  length('Length'),
  weight('Weight');

  const UnitCategory(this.label);
  final String label;

  List<String> get units {
    switch (this) {
      case UnitCategory.temperature:
        return ['°C', '°F', 'K'];
      case UnitCategory.length:
        return ['m', 'cm', 'ft'];
      case UnitCategory.weight:
        return ['kg', 'lb', 'g'];
    }
  }

  bool get allowsNegative => this == UnitCategory.temperature;
}

class UnitConverterService {
  static double convert({
    required UnitCategory category,
    required String fromUnit,
    required String toUnit,
    required double value,
  }) {
    if (fromUnit == toUnit) return value;

    switch (category) {
      case UnitCategory.temperature:
        final celsius = switch (fromUnit) {
          '°C' => value,
          '°F' => (value - 32) * 5 / 9,
          'K' => value - 273.15,
          _ => value,
        };
        return switch (toUnit) {
          '°C' => celsius,
          '°F' => (celsius * 9 / 5) + 32,
          'K' => celsius + 273.15,
          _ => celsius,
        };

      case UnitCategory.length:
        final meters = switch (fromUnit) {
          'm' => value,
          'cm' => value / 100,
          'ft' => value * 0.3048,
          _ => value,
        };
        return switch (toUnit) {
          'm' => meters,
          'cm' => meters * 100,
          'ft' => meters / 0.3048,
          _ => meters,
        };

      case UnitCategory.weight:
        final kg = switch (fromUnit) {
          'kg' => value,
          'lb' => value * 0.45359237,
          'g' => value / 1000,
          _ => value,
        };
        return switch (toUnit) {
          'kg' => kg,
          'lb' => kg / 0.45359237,
          'g' => kg * 1000,
          _ => kg,
        };
    }
  }
}

class CgpaCalculatorService {
  static int totalUnits(List<CourseEntry> courses) =>
      courses.fold(0, (sum, item) => sum + item.creditUnits);

  static double totalPoints(List<CourseEntry> courses) =>
      courses.fold(0.0, (sum, item) => sum + item.weightedPoints);

  static double calculateGpa(List<CourseEntry> courses) {
    final units = totalUnits(courses);
    if (units == 0) return 0.0;
    return totalPoints(courses) / units;
  }
}
