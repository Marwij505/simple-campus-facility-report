import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/facility_report.dart';
import 'report_store.dart';

/// Browser tidak memiliki direktori aplikasi seperti Android.
/// Data tetap berupa teks JSON, tetapi disimpan di penyimpanan browser.
class PlatformReportStore implements ReportStore {
  static const _key = 'facility_reports_v1';

  @override
  Future<List<FacilityReport>?> load() async {
    final preferences = await SharedPreferences.getInstance();
    final text = preferences.getString(_key);
    if (text == null) return null;
    final rows = jsonDecode(text) as List<dynamic>;
    return rows
        .map(
          (row) =>
              FacilityReport.fromJson(Map<String, dynamic>.from(row as Map)),
        )
        .toList();
  }

  @override
  Future<void> save(List<FacilityReport> reports) async {
    final preferences = await SharedPreferences.getInstance();
    final success = await preferences.setString(
      _key,
      jsonEncode(reports.map((report) => report.toJson()).toList()),
    );
    if (!success) throw StateError('Browser storage failed');
  }
}
