import 'package:flutter/material.dart';
import '../models/course_entry.dart';
import '../services/calculators.dart';

class CgpaCalculatorTab extends StatefulWidget {
  const CgpaCalculatorTab({super.key});

  @override
  State<CgpaCalculatorTab> createState() => _CgpaCalculatorTabState();
}

class _CgpaCalculatorTabState extends State<CgpaCalculatorTab> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _unitsController = TextEditingController(text: '3');

  static const _grades = ['A', 'B', 'C', 'D', 'E', 'F'];
  String _selectedGrade = 'A';
  final List<CourseEntry> _courses = [];

  @override
  void dispose() {
    _codeController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;

    final units = int.parse(_unitsController.text.trim());
    final code = _codeController.text.trim().toUpperCase();

    setState(() {
      _courses.add(
        CourseEntry(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          code: code,
          creditUnits: units,
          grade: _selectedGrade,
        ),
      );
      _codeController.clear();
      _unitsController.text = '3';
    });
  }

  void _removeCourse(String id) {
    setState(() => _courses.removeWhere((c) => c.id == id));
  }

  @override
  Widget build(BuildContext context) {
    final gpa = CgpaCalculatorService.calculateGpa(_courses);
    final totalUnits = CgpaCalculatorService.totalUnits(_courses);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextFormField(
                        controller: _codeController,
                        decoration: const InputDecoration(
                          labelText: 'Course Code (e.g. CSC307)',
                          border: OutlineInputBorder(),
                        ),
                        validator: (val) =>
                        (val == null || val.trim().isEmpty) ? 'Required' : null,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextFormField(
                        controller: _unitsController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Units',
                          border: OutlineInputBorder(),
                        ),
                        validator: (val) {
                          final parsed = int.tryParse(val?.trim() ?? '');
                          if (parsed == null || parsed <= 0) {
                            return 'Invalid';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 82,
                      child: DropdownButtonFormField<String>(
                        value: _selectedGrade,
                        decoration: const InputDecoration(
                          labelText: 'Grade',
                          border: OutlineInputBorder(),
                        ),
                        items: _grades
                            .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedGrade = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _addCourse,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Course'),
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    title: const Text('Calculated GPA / CGPA (5.0 Scale)'),
                    subtitle: Text('Total Credit Units: $totalUnits'),
                    trailing: Text(
                      gpa.toStringAsFixed(2),
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: _courses.isEmpty
              ? const Center(child: Text('No courses added yet.'))
              : ListView.builder(
            itemCount: _courses.length,
            itemBuilder: (context, index) {
              final course = _courses[index];
              return ListTile(
                leading: CircleAvatar(child: Text(course.grade)),
                title: Text(course.code),
                subtitle: Text(
                  '${course.creditUnits} units • ${course.weightedPoints.toStringAsFixed(1)} pts',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _removeCourse(course.id),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
