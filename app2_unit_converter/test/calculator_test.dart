import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/models/course_entry.dart';
import 'package:app2_unit_converter/services/calculators.dart';

void main() {
  test('Temperature C to F conversion', () {
    final res = UnitConverterService.convert(
      category: UnitCategory.temperature,
      fromUnit: '°C',
      toUnit: '°F',
      value: 0,
    );
    expect(res, closeTo(32.0, 0.001));
  });

  test('CGPA calculation with multiple courses', () {
    final courses = [
      CourseEntry(id: '1', code: 'CSC307', creditUnits: 3, grade: 'A'),
      CourseEntry(id: '2', code: 'MTH301', creditUnits: 2, grade: 'B'),
    ];
    expect(CgpaCalculatorService.calculateGpa(courses), closeTo(4.6, 0.001));
  });
}
