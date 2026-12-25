class CourseEntry {
  CourseEntry({
    required this.id,
    required this.code,
    required this.creditUnits,
    required this.grade,
  });

  final String id;
  final String code;
  final int creditUnits;
  final String grade;

  double get gradePoints {
    switch (grade) {
      case 'A':
        return 5.0;
      case 'B':
        return 4.0;
      case 'C':
        return 3.0;
      case 'D':
        return 2.0;
      case 'E':
        return 1.0;
      default:
        return 0.0;
    }
  }

  double get weightedPoints => creditUnits * gradePoints;
}
