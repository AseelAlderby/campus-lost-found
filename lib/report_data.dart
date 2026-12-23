

import 'package:hive_ce_flutter/hive_ce_flutter.dart';

List<Map<String, dynamic>> reports = [];

// Load saved reports from Hive
void loadReports() {
  final box = Hive.box('reports');

  reports = box.values
      .map((item) => Map<String, dynamic>.from(item))
      .toList();
}

// Save a new report to Hive
Future<void> saveReport(Map<String, dynamic> report) async {
  final box = Hive.box('reports');

  await box.add(report);
  reports.add(report);
}

