import 'package:flutter/material.dart';
import 'tabs/cgpa_calculator_tab.dart';
import 'tabs/unit_converter_tab.dart';

void main() {
  runApp(const SmartCalculatorApp());
}

class SmartCalculatorApp extends StatelessWidget {
  const SmartCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Unit & CGPA Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Unit & CGPA Calculator'),
            bottom: const TabBar(
              tabs: [
                Tab(icon: Icon(Icons.straighten), text: 'Unit Converter'),
                Tab(icon: Icon(Icons.school), text: 'CGPA'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              UnitConverterTab(),
              CgpaCalculatorTab(),
            ],
          ),
        ),
      ),
    );
  }
}
